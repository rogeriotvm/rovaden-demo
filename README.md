# Site estático de demonstração

A cada push na `main`, o GitHub Actions gera e testa a imagem e a envia ao GHCR com a tag do commit.
Porta do container: 8080. Verificação de saúde: `/healthz`.
