# Laboratório IaC 3 <a name="topo"></a>

## Observabilidade

Este laboratório demonstra uma aplicação simples com frontend, backend, Prometheus e Grafana, com foco em monitoramento e exposição de métricas.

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
cd laboratorio-iac/observabilidade
```

#### 2. Crie os serviços com Docker Compose:

```bash
docker compose up --build -d
```

> Isso irá iniciar os seguintes serviços: `frontend`, `backend`, `prometheus` e `grafana`.

#### 3. Verifique o ambiente funcionando:

- Rode o seguinte comando para verificar que os containers foram criados e estão rodando:
  ```bash
  docker ps
  ```
  > Exemplo de saída esperada:
    ```
    CONTAINER ID   IMAGE               NAME                PORTS
    xxx123         grafana/grafana     lab-grafana         0.0.0.0:3000->3000/tcp
    xxx456         prom/prometheus     lab-prometheus      0.0.0.0:9090->9090/tcp
    xxx789         backend             lab-backend         0.0.0.0:5000->5000/tcp
    xxxabc         frontend            lab-frontend        0.0.0.0:8080->80/tcp
    ```

| Serviço     | URL                                  | Descrição                                      |
|-------------|--------------------------------------|------------------------------------------------|
| Frontend    | http://localhost:8080                | Página web estática que consome o backend      |
| Backend API | http://localhost:5000/api/message    | Retorna uma mensagem em JSON                   |
| Prometheus  | http://localhost:9090                | Interface do Prometheus                        |
| Grafana     | http://localhost:3000                | Dashboard de métricas (login: `admin`/`admin`) |

##### Métricas no Prometheus:

- Acesse http://localhost:9090/targets.
- Verifique se o target `backend:5000` está UP.
- Em http://localhost:9090/graph, busque por `backend_requests_total`.

#### 4. Encerrando o ambiente

```bash
docker compose down
```

#### 5. Limpeza (opcional)

Para remover todos os volumes e imagens associadas:

```bash
docker compose down --volumes --rmi all
```

## Referências <a name="refs"></a>

- [Documentação Docker](https://docs.docker.com/reference/)
- [Documentação Docker Compose](https://docs.docker.com/compose/)
- [Documentação Prometheus](https://prometheus.io/docs/prometheus/latest/getting_started/)
- [Documentação Grafana](https://grafana.com/docs/grafana/latest/getting-started/)

---

Voltar ao [início](#topo).
