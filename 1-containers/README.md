# Laboratório CI/CD - ETA 2025.2 / DevOps

Este repositório contém o laboratório realizado em aula, para fixação de conceitos básicos de containers com Docker.

## Objetivo

Em duplas, executar alguns comandos com Docker na máquina dos estudantes:

- Verificar informações básicas do Docker;
- Baixar uma imagem;
- Construir uma imagem;
- Executar um container;
- Exibir logs do container;
- Executar container com terminal;
- Executar container com volume e rede;
- Gerenciar containers e imagens locais.

## Verificar ambiente

1. Clonar este repostiório:

    ```bash
    git clone https://gitlab.com/eta-2025.2-devops/1-containers.git
    ```

2. No diretório clonado, construir e subir os containers:

    ```bash
    docker compose up --build
    ```
3. Abrir o navegador em:

    > http://localhost:5000/

4. Verificar o texto exibido:

    > Hello, Docker!

## Outros comandos úteis

- [Guia de comandos Docker e Docker Compose.](comandos-docker.md)
