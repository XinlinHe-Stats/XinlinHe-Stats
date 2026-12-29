# Can more survey items compensate for shared measurement error?

Xinlin He

Imagine a survey measuring financial strain with several questions that all rely on the same recall period. A respondent who forgets an expense may shift several answers in the same direction. How much does averaging help?

Run `Rscript --vanilla simulate.R` in this directory using base R. The script generates all inputs, fixes the seed and writes eight rows to results.csv. Each condition uses 1,000 independent samples of 500 observations.

Let X be standard normal latent strain and Y = 0.6 X + e a hypothetical burden index. Each indicator is X + sqrt(rho) U + sqrt(1 − rho) V_j. X, e, U and all V_j are independent standard normals. U is shared within a person. All indicators have unit loading and unit error variance.

The mean of k indicators has error variance rho + (1 − rho)/k. Regressing Y on that mean gives a population slope of 0.6 / (1 + rho + (1 − rho)/k). As k grows, this approaches 0.6 for independent errors and 0.4 for rho = 0.5. At twelve items the simulated estimates are 0.554 and 0.389.

Coverage is the proportion of conventional 95% OLS intervals that contain the latent slope 0.6. The regression estimates the association with the observed score, so its intervals need not cover the latent target. The script checks each Monte Carlo mean against its analytical prediction within five simulation standard errors.

This illustration assumes equal loadings, equal precision and additive errors independent of strain. An empirical study would need evidence for those assumptions, such as repeated measurements collected by different methods.

## Replication check

| Items | Independent errors | Correlated errors (ρ = 0.5) |
| ---: | ---: | ---: |
| 1 | 0.300 | 0.300 |
| 3 | 0.450 | 0.360 |
| 6 | 0.515 | 0.377 |
| 12 | 0.554 | 0.389 |

Entries are mean estimated slopes. The latent slope is 0.600 in every condition. The last column changes little from six to twelve items because all items share part of their error.

Tested with R 4.5.1. Running the script replaces results.csv in the working directory. No external datasets or packages are required.

## Provenance

This is an educational example developed with AI assistance for the simulation code, analysis and presentation. It uses no participant records.
