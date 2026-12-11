# Baixa os relatórios originais do RPubs para dentro do portfólio.
# Rode UMA vez, com o projeto aberto no RStudio:  source("baixar-originais.R")
# Cada arquivo vira projetos/<projeto>/original.html e passa a ser servido pelo seu site,
# sem depender do RPubs (que sai do ar em 31/12/2031).

originais <- c(
  "covid-dashboard"          = "695851_df6b92eacf61470cb72642902fbf41d7",  # ~44 MB
  "covid-bahia"              = "600218_2c630b69790f4fde8615f4a391d9f097",
  "covid-casos-acumulados"   = "597653_c2c7461e408f4301848affd40c149d1b",
  "covid-media-movel"        = "639674_737f20079e844c71bbf5839600218403",
  "path-analysis"            = "895959_a74991c8975342c680f46a3bc9f1e59e",
  "cacau-sul-bahia"          = "572753_146a7d3d46d445af96d99a7caea61096",
  "precipitacao-elevacao-sp" = "790732_0ab83e8b16e34300baee777758316115"
)

options(timeout = 600)  # o dashboard é grande
base <- "https://rstudio-pubs-static.s3.amazonaws.com/"

for (p in names(originais)) {
  destino <- file.path("projetos", p, "original.html")
  download.file(paste0(base, originais[[p]], ".html"), destino, mode = "wb", quiet = TRUE)
  message("ok: ", destino, " (", round(file.size(destino) / 1e6, 1), " MB)")
}
