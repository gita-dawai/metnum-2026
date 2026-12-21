# Tabel selisih terbagi Newton.
# Input : x (simpul, tahun - tahun_awal), y (nilai produksi pada simpul)
# Proses: f[xi..xi+j] = (f[xi+1..xi+j] - f[xi..xi+j-1]) / (xi+j - xi)
# Output: matriks n x n; baris pertama = koefisien Newton c0, c1, ..., c(n-1)
selisih_terbagi <- function(x, y) {
  m <- length(x)
  tabel <- matrix(NA_real_, nrow = m, ncol = m)
  tabel[, 1] <- y                                   # orde 0
  for (j in 2:m) {                                  # orde 1, 2, ..., m-1
    for (i in 1:(m - j + 1)) {
      tabel[i, j] <- (tabel[i + 1, j - 1] - tabel[i, j - 1]) /
        (x[i + j - 1] - x[i])
    }
  }
  tabel
}

# Evaluasi polinom Newton dengan perkalian bersarang (skema Horner):
# p(t) = c0 + (t-x0)(c1 + (t-x1)(c2 + ...))
newton_eval <- function(x, koef, t) {
  m <- length(koef)
  p <- rep(koef[m], length(t))
  if (m > 1) for (k in (m - 1):1) p <- koef[k] + (t - x[k]) * p
  p
}

interpolasi_newton <- function(x, y, t) {
  tabel <- selisih_terbagi(x, y)
  newton_eval(x, tabel[1, ], t)
}

# Galat: acuan = nilai observasi yang sengaja disembunyikan
galat_abs <- function(aktual, hampiran) abs(aktual - hampiran)
galat_rel <- function(aktual, hampiran) abs(aktual - hampiran) / abs(aktual) * 100

max(eks1$beda_newton_lagrange)