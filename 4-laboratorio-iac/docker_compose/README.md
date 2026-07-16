# Laboratório IaC 2 <a name="topo"></a>

## Conteinerização com Docker Compose

Este laboratório demonstra como podemos utilizar o Docker Compose para criar um ambiente de containers e serviços integrados.

#### Sumário:
1. [Pré-requisitos](#pre-req)
2. [Como executar](#como-exe)
3. [Referências](#refs)

## Pré-requisitos <a name="pre-req"></a>

- Docker instalado: https://docs.docker.com/get-docker/
    > Se necessário, configure o comando `docker` para rodar sem elevação no Linux (`sudo`):
    >
    > [Step 2 — Executing the Docker Command Without Sudo (DigitalOcean)](https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-on-ubuntu-22-04#step-2-executing-the-docker-command-without-sudo-optional)

- Docker Compose plugin instalado: https://docs.docker.com/compose/install/


## Como executar <a name="como-exe"></a>

#### 1. Clone ou baixe este repositório:

```bash
git clone git@gitlab.com:eta-2025.1-devops/laboratorio-iac.git
cd laboratorio-iac/docker_compose
```

#### 2. Crie os serviços com Docker Compose:

```bash
docker compose up --build -d
```

#### 3. Verifique o ambiente funcionando:

- Acesse no navegador:
    > http://localhost:8080

- Rode o seguinte comando para verificar que os containers foram criados e estão rodando:
  ```bash
  docker ps
  ```
  > Exemplo de saída esperada:
    ```
    CONTAINER ID   IMAGE                    COMMAND                  CREATED         STATUS         PORTS                                         NAMES
    2aa2b393f21d   docker_compose-backend   "python app.py"          3 minutes ago   Up 3 minutes   0.0.0.0:5000->5000/tcp, [::]:5000->5000/tcp   docker_compose-backend-1
    07d067c9d94b   nginx:alpine             "/docker-entrypoint.…"   3 minutes ago   Up 3 minutes   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp       docker_compose-frontend-1
    ```

#### 4. Altere as configurações:

No arquivo docker-compose.yml, altere a porta do frontend, de 8080 para 8000.


#### 5. Aplique a alteração:

```bash
docker compose up --build -d
```

#### 6. Acesse novamente no navegador:

> http://localhost:8080 (deve falhar)
>
> http://localhost:8000 (deve funcionar)

#### 7. Altere o código:

Agora, com o que você aprendeu:
- Altere a mensagem retornada pelo backend;
- Suba novamente os containers;
- Acesse o navegador (http://localhost:8000).

#### 8. Destrua a infraestrutura criada:

```bash
docker compose down
```

> Confirme com "y" quando solicitado.

#### 9. Verifique que a infraestrutura foi desprovisionada:

- Acesse no navegador:
    > http://localhost:8000 (deve falhar)

- Rode o comando para verificar que o container foi removido:
  ```bash
  docker ps
    ```
  > Saída esperada:
    ```
    CONTAINER ID   IMAGE          COMMAND                  CREATED         STATUS         PORTS                  NAMES
    ```

## Referências <a name="refs"></a>

- [Documentação Docker](https://docs.docker.com/reference/)
- [Documentação Docker Compose](https://docs.docker.com/compose/)

---
Voltar ao [início](#topo).
