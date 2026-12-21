# nma_preview.R — PREVIEW DRAFT network meta-analysis (fd-pds-nma)
#
# DRAFT — NOT FOR SUBMISSION. Uses only the 33 full texts read so far (see 01_protocol/decision-log.md,
# 2026-12-21). gemtc/netmeta could not be installed (no CRAN access in this environment), so:
#   * Bayesian NMA: NICE DSU TSD2 binomial-logit model written directly in JAGS (rjags), fixed effect
#     (primary: no comparison is informed by more than one trial, so tau is not estimable from the data)
#     and random effects with sd ~ half-normal(0, 0.5) (sensitivity).
#   * Frequentist check: contrast-based common-effect NMA with metafor::rma.mv (log OR).
# Run from the project root:  Rscript 06_analysis/nma_preview.R

suppressPackageStartupMessages({
  library(rjags); library(coda); library(metafor); library(ggplot2); library(igraph)
})
set.seed(20261221)
out_dir <- "06_analysis"
fig_dir <- file.path(out_dir, "figures"); tab_dir <- file.path(out_dir, "tables")
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(tab_dir, showWarnings = FALSE, recursive = TRUE)

ext <- read.csv("05_extraction/extraction.csv", stringsAsFactors = FALSE)
REF <- "placebo"
N_ITER <- 50000; N_BURN <- 20000; N_CHAIN <- 3

# ---------------------------------------------------------------- JAGS models (TSD2, binomial logit)
model_fe <- "
model {
  for (i in 1:ns) {
    mu[i] ~ dnorm(0, 0.0001)
    for (k in 1:na[i]) {
      r[i,k] ~ dbin(p[i,k], n[i,k])
      logit(p[i,k]) <- mu[i] + d[t[i,k]] - d[t[i,1]]
    }
  }
  d[1] <- 0
  for (k in 2:nt) { d[k] ~ dnorm(0, 0.0001) }
}"

model_re <- "
model {
  for (i in 1:ns) {
    w[i,1] <- 0
    delta[i,1] <- 0
    mu[i] ~ dnorm(0, 0.0001)
    for (k in 1:na[i]) {
      r[i,k] ~ dbin(p[i,k], n[i,k])
      logit(p[i,k]) <- mu[i] + delta[i,k]
    }
    for (k in 2:na[i]) {
      delta[i,k] ~ dnorm(md[i,k], taud[i,k])
      md[i,k] <- d[t[i,k]] - d[t[i,1]] + sw[i,k]
      taud[i,k] <- tau * 2 * (k - 1) / k
      w[i,k] <- (delta[i,k] - d[t[i,k]] + d[t[i,1]])
      sw[i,k] <- sum(w[i,1:(k-1)]) / (k - 1)
    }
  }
  d[1] <- 0
  for (k in 2:nt) { d[k] ~ dnorm(0, 0.0001) }
  sd ~ dnorm(0, 4) T(0,)      # half-normal(0, 0.5)
  tau <- pow(sd, -2)
}"

build_data <- function(dat) {
  trts <- c(REF, sort(setdiff(unique(dat$treatment), REF)))
  studies <- unique(dat$study_id)
  na <- sapply(studies, function(s) sum(dat$study_id == s))
  r <- n <- t <- matrix(NA, length(studies), max(na))
  for (i in seq_along(studies)) {
    s <- dat[dat$study_id == studies[i], ]
    # baseline arm = placebo if present, else alphabetical first
    s <- s[order(s$treatment != REF, match(s$treatment, trts)), ]
    r[i, seq_len(nrow(s))] <- s$events
    n[i, seq_len(nrow(s))] <- s$n
    t[i, seq_len(nrow(s))] <- match(s$treatment, trts)
  }
  list(jags = list(r = r, n = n, t = t, na = unname(na), ns = length(studies), nt = length(trts)),
       trts = trts, studies = studies)
}

fit_jags <- function(dat, re = FALSE) {
  bd <- build_data(dat)
  inits <- lapply(1:N_CHAIN, function(ch) list(.RNG.name = "base::Mersenne-Twister", .RNG.seed = 100 + ch))
  m <- jags.model(textConnection(if (re) model_re else model_fe), data = bd$jags, inits = inits,
                  n.chains = N_CHAIN, quiet = TRUE)
  update(m, N_BURN, progress.bar = "none")
  vars <- c("d", if (re) "sd")
  s <- coda.samples(m, vars, n.iter = N_ITER, thin = 5, progress.bar = "none")
  dcols <- grep("^d\\[", colnames(s[[1]]))
  rhat <- gelman.diag(s[, dcols[-1]], multivariate = FALSE)$psrf[, 1]
  ess <- effectiveSize(s[, dcols[-1]])
  draws <- as.matrix(s)
  list(draws = draws, trts = bd$trts, rhat = rhat, ess = ess, re = re)
}

# Pooled placebo response (for absolute effects and OR -> RR): placebo arms of the analysed set
placebo_risk <- function(dat) {
  p <- dat[dat$treatment == REF, ]
  sum(p$events) / sum(p$n)
}

summarise_vs_ref <- function(fit, p0) {
  d <- fit$draws[, grep("^d\\[", colnames(fit$draws)), drop = FALSE]
  res <- lapply(2:ncol(d), function(k) {
    lor <- d[, k]
    or <- exp(lor)
    p1 <- or * p0 / (1 - p0 + or * p0)
    rr <- p1 / p0
    q <- function(x) quantile(x, c(.5, .025, .975))
    data.frame(treatment = fit$trts[k],
               OR = q(or)[1], OR_lo = q(or)[2], OR_hi = q(or)[3],
               RR = q(rr)[1], RR_lo = q(rr)[2], RR_hi = q(rr)[3],
               per1000_diff = q(1000 * (p1 - p0))[1], per1000_lo = q(1000 * (p1 - p0))[2],
               per1000_hi = q(1000 * (p1 - p0))[3],
               P_better_than_placebo = mean(lor > 0),
               Rhat = unname(fit$rhat[k - 1]), ESS = round(unname(fit$ess[k - 1])),
               row.names = NULL)
  })
  do.call(rbind, res)
}

sucra <- function(fit) {
  d <- fit$draws[, grep("^d\\[", colnames(fit$draws)), drop = FALSE]
  nt <- ncol(d)
  rk <- t(apply(d, 1, function(x) rank(-x, ties.method = "random")))   # 1 = best (higher response)
  probs <- sapply(1:nt, function(k) tabulate(rk[, k], nbins = nt) / nrow(rk))
  cum <- apply(probs, 2, cumsum)
  data.frame(treatment = fit$trts,
             SUCRA = colSums(cum[-nt, , drop = FALSE]) / (nt - 1),
             P_best = probs[1, ],
             median_rank = apply(rk, 2, median),
             rank_lo = apply(rk, 2, quantile, .025), rank_hi = apply(rk, 2, quantile, .975))
}

league <- function(fit) {
  d <- fit$draws[, grep("^d\\[", colnames(fit$draws)), drop = FALSE]
  nt <- ncol(d); M <- matrix("", nt, nt, dimnames = list(fit$trts, fit$trts))
  for (a in 1:nt) for (b in 1:nt) {
    if (a == b) { M[a, b] <- fit$trts[a]; next }
    x <- exp(d[, a] - d[, b]); q <- quantile(x, c(.5, .025, .975))
    M[a, b] <- sprintf("%.2f (%.2f-%.2f)", q[1], q[2], q[3])   # row vs column, OR
  }
  M
}

# ---------------------------------------------------------------- frequentist check (metafor)
freq_nma <- function(dat) {
  trts <- c(REF, sort(setdiff(unique(dat$treatment), REF)))
  rows <- list(); Vblocks <- list()
  for (s in unique(dat$study_id)) {
    a <- dat[dat$study_id == s, ]
    a <- a[order(a$treatment != REF, match(a$treatment, trts)), ]
    e <- a$events + 0.5 * any(a$events == 0 | a$events == a$n)
    nn <- a$n + 1 * any(a$events == 0 | a$events == a$n)
    lo <- log(e / (nn - e)); v <- 1 / e + 1 / (nn - e)
    k <- nrow(a)
    for (j in 2:k) {
      x <- setNames(rep(0, length(trts) - 1), trts[-1])
      if (a$treatment[j] != REF) x[a$treatment[j]] <- 1
      if (a$treatment[1] != REF) x[a$treatment[1]] <- -1
      rows[[length(rows) + 1]] <- data.frame(study = s, yi = lo[j] - lo[1], t(x), check.names = FALSE)
    }
    V <- matrix(v[1], k - 1, k - 1); diag(V) <- v[1] + v[-1]
    Vblocks[[length(Vblocks) + 1]] <- V
  }
  df <- do.call(rbind, rows)
  V <- as.matrix(Matrix::bdiag(Vblocks))
  X <- as.matrix(df[, trts[-1], drop = FALSE])
  fit <- rma.mv(yi = df$yi, V = V, mods = X, intercept = FALSE, method = "FE")
  data.frame(treatment = trts[-1], OR = exp(coef(fit)), OR_lo = exp(fit$ci.lb), OR_hi = exp(fit$ci.ub),
             row.names = NULL)
}

# ---------------------------------------------------------------- run
eff <- ext[ext$outcome == "global_response", ]
sets <- list(
  primary_fe      = list(dat = eff[eff$evidence_set == "primary", ], re = FALSE),
  primary_re_hn05 = list(dat = eff[eff$evidence_set == "primary", ], re = TRUE),
  sens_talley_fe  = list(dat = eff[eff$study_id != "Song1998", ], re = FALSE),
  sens_sinha_itt  = list(dat = within(eff[eff$evidence_set == "primary", ], {
                      n[study_id == "Sinha2021" & treatment == "acotiamide"] <- 107
                      n[study_id == "Sinha2021" & treatment == "mosapride"] <- 111 }), re = FALSE)
)
p0_primary <- placebo_risk(sets$primary_fe$dat)

results <- list(); fits <- list()
for (nm in names(sets)) {
  dat <- sets[[nm]]$dat
  f <- fit_jags(dat, re = sets[[nm]]$re)
  fits[[nm]] <- f
  r <- summarise_vs_ref(f, p0_primary); r$analysis <- nm
  if (sets[[nm]]$re) r$posterior_sd_median <- median(f$draws[, "sd"])
  results[[nm]] <- r
}
res <- do.call(rbind, lapply(results, function(x) { x$posterior_sd_median <- if (is.null(x$posterior_sd_median)) NA else x$posterior_sd_median; x }))
write.csv(res, file.path(tab_dir, "nma_vs_placebo_all_analyses.csv"), row.names = FALSE)

prim <- fits$primary_fe
write.csv(sucra(prim), file.path(tab_dir, "ranking_primary.csv"), row.names = FALSE)
write.csv(league(prim), file.path(tab_dir, "league_table_primary_OR.csv"))
freq <- freq_nma(sets$primary_fe$dat)
write.csv(freq, file.path(tab_dir, "frequentist_check_primary.csv"), row.names = FALSE)
freq_s <- freq_nma(sets$sens_talley_fe$dat)
write.csv(freq_s, file.path(tab_dir, "frequentist_check_sensitivity.csv"), row.names = FALSE)

# Song 1998 (levosulpiride vs placebo, 12/17 vs 0/15): zero events in the placebo arm make the network
# estimate depend on the vague prior, so it is reported alone (OR with 0.5 continuity correction).
song <- ext[ext$study_id == "Song1998" & ext$outcome == "global_response", ]
es <- escalc("OR", ai = song$events[song$treatment == "levosulpiride"], n1i = song$n[song$treatment == "levosulpiride"],
             ci = song$events[song$treatment == "placebo"], n2i = song$n[song$treatment == "placebo"], add = 0.5, to = "only0")
write.csv(data.frame(study = "Song1998", OR = exp(es$yi), OR_lo = exp(es$yi - 1.96 * sqrt(es$vi)),
                     OR_hi = exp(es$yi + 1.96 * sqrt(es$vi))), file.path(tab_dir, "song1998_single_trial.csv"), row.names = FALSE)

# Harms: any adverse event
ae <- ext[ext$outcome == "any_adverse_event", ]
ae_sets <- list(ae_primary_fe = ae[ae$evidence_set == "primary", ], ae_with_tae_fe = ae)
ae_res <- do.call(rbind, lapply(names(ae_sets), function(nm) {
  f <- fit_jags(ae_sets[[nm]], re = FALSE)
  r <- summarise_vs_ref(f, placebo_risk(ae_sets[[nm]])); r$analysis <- nm; r
}))
write.csv(ae_res, file.path(tab_dir, "nma_adverse_events.csv"), row.names = FALSE)

# ---------------------------------------------------------------- figures (300 dpi)
net_plot <- function(dat, file, title) {
  pairs <- do.call(rbind, lapply(split(dat, dat$study_id), function(s) {
    cmb <- combn(s$treatment, 2); data.frame(from = cmb[1, ], to = cmb[2, ], study = s$study_id[1])
  }))
  ed <- aggregate(study ~ from + to, pairs, length)
  nodes <- aggregate(n ~ treatment, dat, sum)
  g <- graph_from_data_frame(ed, directed = FALSE, vertices = nodes)
  png(file, width = 6, height = 5, units = "in", res = 300)
  par(mar = c(1, 1, 3, 1))
  set.seed(3)
  plot(g, layout = layout_with_kk(g), vertex.size = 10 + 25 * sqrt(V(g)$n / max(V(g)$n)),
       vertex.color = "grey85", vertex.frame.color = "grey30", vertex.label.color = "black",
       vertex.label.cex = 0.9, vertex.label.family = "sans", vertex.label.dist = 2.6, vertex.label.degree = pi/2,
       edge.width = 2 + 2 * E(g)$study, edge.color = "grey40",
       edge.label = E(g)$study, edge.label.cex = 0.8, edge.label.color = "grey20")
  title(title, cex.main = 0.95, font.main = 1)
  mtext("Node size = analysed patients; edge label = number of trials", side = 1, cex = 0.7)
  dev.off()
}
net_plot(sets$primary_fe$dat, file.path(fig_dir, "network_primary.png"),
         "Primary network: PDS populations (3 trials)")
net_plot(sets$sens_talley_fe$dat, file.path(fig_dir, "network_sensitivity.png"),
         "Sensitivity network: + Talley 2015 Rome II proxy (4 trials)")

fp <- res[res$analysis %in% c("primary_fe", "primary_re_hn05", "sens_talley_fe"), ]
fp$analysis <- factor(fp$analysis, levels = c("primary_fe", "primary_re_hn05", "sens_talley_fe"),
                      labels = c("Primary (fixed effect)", "Primary (random effects, HN(0.5))",
                                 "+ Talley 2015 Rome II proxy (fixed effect)"))
p <- ggplot(fp, aes(x = OR, y = treatment, colour = analysis)) +
  geom_vline(xintercept = 1, linetype = 2, colour = "grey50") +
  geom_pointrange(aes(xmin = OR_lo, xmax = OR_hi), position = position_dodge(width = 0.6), size = 0.35) +
  scale_x_log10() + scale_colour_manual(values = c("black", "grey55", "#1b7f79")) +
  labs(x = "Odds ratio of global response vs placebo (log scale; >1 favours drug)", y = NULL, colour = NULL,
       title = "PREVIEW DRAFT - not for submission") +
  theme_minimal(base_size = 10) + theme(legend.position = "bottom", legend.direction = "vertical",
                                        plot.title = element_text(colour = "#b00020", size = 9))
ggsave(file.path(fig_dir, "forest_vs_placebo.png"), p, width = 6.5, height = 4.5, dpi = 300, bg = "white")

# ---------------------------------------------------------------- diagnostics log
sink(file.path(out_dir, "nma_preview_log.txt"))
cat("Preview NMA run", format(Sys.time()), "\n")
cat("R", R.version.string, "| rjags", as.character(packageVersion("rjags")),
    "| JAGS", rjags::jags.version() |> as.character(), "| metafor", as.character(packageVersion("metafor")), "\n")
cat("Chains", N_CHAIN, "burn-in", N_BURN, "iterations", N_ITER, "thin 5\n")
cat("Pooled placebo response (primary set):", round(p0_primary, 3), "\n\n")
for (nm in names(fits)) cat(nm, "max Rhat:", round(max(fits[[nm]]$rhat), 3),
                            "min ESS:", round(min(fits[[nm]]$ess)), "\n")
cat("\nExcluding Sinha 2021 disconnects mosapride and nortriptyline from placebo: that sensitivity analysis is not possible.\n")
cat("\nClosed loops in primary network: none -> inconsistency not assessable (no node-split, no design-by-treatment test).\n")
sink()
cat("done\n")
