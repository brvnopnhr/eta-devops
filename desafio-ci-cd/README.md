# Desafio CI/CD - ETA 2025.1 / DevOps

Este repositório contém arquivos básicos para o desafio de CI/CD, a ser realizados pelos estudantes para a primeira avaliação da disciplina de DevOps.


## Instruções

* **Objetivo**: incrementar a pipeline fornecida no repositório da atividade (ou desafio1.zip no Classroom), **adicionando regras** por tipo de evento, passos manuais e dependências (*mais detalhes nas seções seguintes*).

* **Entrega**: postar na atividade do Classroom:
  - **Nome Completo** da sua dupla/trio;
  - **Link** para o **seu repositório** no GitLab;
  - **Print da pipeline** executada (semelhante à *imagem abaixo*).

    ![Pipeline de Integração Contínua com os estágios "build", "test", "deploy-staging" e "deploy-production"](pipeline-desafio1.png)

* **Prazo**: Até as **18h00** da sexta-feira de nossa próxima aula, **dia 24/abril** (não há possibilidade de prorrogação!)

* **Duplas**: Devem ser mantidas as duplas das atividades realizadas em aula (*avisar com antecedência caso seja necessário mudar sua dupla!*)

* **Avaliação**: O trabalho será pontuado somando-se as notas descritas ao lado de cada requisitos cumprido, conforme **próxima seção**.


## Requisitos

Para que sua entrega para esta atividade seja considerada completa (nota = 100%), *sua pipeline **deve***:

1. Conter os estágios: `build`, `test`, `staging` e `production` (nota: **+ 15%**).
    
    a. O estágio `build` deve conter o job `build-app`.
    
    b. O estágio `test` deve conter os jobs `lint`, `unit-test` e `integration-test`.
    
    c. O estágio `staging` deve conter o job `deploy-to-staging`.
    
    d. O estágio production deve conter os jobs `confirm-production` e `deploy-to-production`.

2. Iniciar automaticamente os jobs dos estágios `build` e `test` quando for realizado um novo commit, independente da branch, executando com sucesso (nota: **+ 15%**).

3. Iniciar o job `deploy-to-staging` automaticamente, ***apenas se*** um merge request for realizado para a branch `develop`. Em *outros casos*, a sua execução ***deve ser manual**, finalizando com sucesso*  (nota: **+ 20%**).

4. Habilitar o estágio `production` ***somente se*** for realizado um merge na branch `main` (i.e. *ter um merge request confirmado e executado*). Em outros casos, o mesmo ***não deve ser exibido na pipeline***  (nota: **+ 20%**).

5. O job `confirm-production` ***deve ser manual***, porém o job `deploy-to-production` deve ser executado *automaticamente*, ***somente depois*** de executado o job  `confirm-production`, finalizando com sucesso (nota: **+ 30%**).


## Dicas

* Você pode alterar, visualizar e validar a sua pipeline antes do commit, através do editor de pipelines do GitLab (ver imagens abaixo):

    ![Opções de edição de pipeline no GitLab](editar-pipeline.png)

    ![Visualização da pipeline no editor do GitLab](visualizar-pipeline.png)

* Você **pode e deve** usar as referências do GitLab CI para realizar o desafio (ver seção seguinte).

* Para que a pipeline funcione, é preciso ter um arquivo na raiz do repositório com o nome exato `.gitlab-ci.yml` (note o “ponto” no início do nome; ele é mandatório!)

* É possível realizar todas as edições ao projeto localmente (realizando clone, commit e push via git), ou no próprio site do GitLab, via Web IDE, porém somente será necessário alterar o arquivo de pipeline.

* Assim como em Python, o YAML exige que a indentação seja consistente (em tipo e número de caracteres) em todo o arquivo.

* Diferenciar os comandos de deploy com `npm run deploy -- --env=staging` e `npm run deploy -- --env=production`.


## Referências

* Manual do Git: https://git-scm.com/docs/git/pt_BR

* Referência do GitlabCI: https://docs.gitlab.com/ci/

* Variáveis pré-definidas do GitLabCI: https://docs.gitlab.com/ci/variables/predefined_variables/

* Controle de fluxo nas pipelines: https://docs.gitlab.com/ci/jobs/job_rules/ ou https://docs.gitlab.com/ci/yaml/workflow/

* Exemplos de pipelines criadas por merge request: https://docs.gitlab.com/ci/pipelines/merge_request_pipelines/

* Cursos do GitLabCI (em Inglês): https://university.gitlab.com/pages/ci-cd-content

* Comparativo de funcionalidades GitlabCI x GitHub Actions: https://thexz3dev.medium.com/feature-parity-comparison-gitlab-ci-cd-vs-github-actions-37401d3e3b1c 

### Testing test-ci