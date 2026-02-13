# 🚀 DevOps Journey utilizando Azure DevOps + AKS + Terraform

![Azure-DevOps](https://imgur.com/J2F5qPP.png)

---

## 📌 Sobre o Projeto

Este projeto demonstra uma jornada completa de DevOps utilizando Azure DevOps, Terraform e Azure Kubernetes Service (AKS), simulando um ambiente corporativo real.

O objetivo é implementar um pipeline CI/CD completo, provisionar infraestrutura como código e realizar deploy automatizado de aplicações containerizadas em Kubernetes, com monitoramento e testes automatizados.

A estrutura foi pensada para reproduzir um cenário real de produção, incluindo segurança, observabilidade e boas práticas de governança em cloud.

---

# 🏗️ Arquitetura da Solução

A solução contempla:

- Azure DevOps (Repos + Pipelines)
- Terraform (Infraestrutura como Código)
- Azure Kubernetes Service (AKS)
- Azure Container Registry (ACR)
- Azure Key Vault
- Application Insights
- Azure Monitor
- Log Analytics
- Inspec para testes de infraestrutura

---

# 🧠 Decisões Arquiteturais

- Uso de Infrastructure as Code com Terraform
- Separação entre provisionamento de infraestrutura e deploy de aplicação
- Pipeline como código no Azure DevOps
- Controle de acesso via Azure AD
- Uso de Managed Identity no AKS
- Armazenamento seguro de secrets via Key Vault
- Observabilidade via Application Insights + Azure Monitor
- Testes automatizados de infraestrutura com Inspec

---

# ⚙️ Stack Tecnológica

- **Azure DevOps**
- **Azure Kubernetes Service (AKS)**
- **Terraform**
- **Azure Container Registry (ACR)**
- **Azure Key Vault**
- **Azure Monitor**
- **Application Insights**
- **Log Analytics**
- **Docker**
- **Inspec-Azure**
- **Git**

---

# 🔄 Pipeline CI/CD

O fluxo CI/CD implementado segue o seguinte padrão:

1. Desenvolvedor realiza alteração no código
2. Commit é enviado para Azure Repos
3. Pipeline é acionado automaticamente (CI)
4. Build da aplicação e criação da imagem Docker
5. Push da imagem para Azure Container Registry
6. Deploy automático no cluster AKS (CD)
7. Monitoramento e coleta de métricas via Application Insights
8. Coleta de telemetria via Azure Monitor

![CI/CD](images/cicdimage.png)

---

# 🚀 Provisionamento de Infraestrutura

A infraestrutura é provisionada via Terraform e inclui:

- Resource Groups
- AKS Cluster
- Azure Container Registry
- Azure Key Vault
- Application Insights
- Role Assignments (AKS ↔ ACR)
- Storage Account para state remoto do Terraform

Exemplo de provisionamento via pipeline:

```bash
terraform init
terraform plan
terraform apply
```

O state do Terraform é armazenado em Blob Storage remoto para controle seguro e colaborativo.

---

# 🐳 Deploy da Aplicação

1️⃣ Build da imagem Docker

```bash
docker build -t sample-app .
```

2️⃣ Push para Azure Container Registry

```bash
docker push <acr-name>.azurecr.io/sample-app
```

3️⃣ Deploy no AKS via pipeline

- Atualização automática da tag
- Configuração por ambiente
- Deploy automatizado via Azure DevOps

---

# 🔐 Segurança Implementada

## Identidade e Acesso
- Azure AD Group para administradores do AKS
- Service Principal para Azure DevOps
- Role Assignment entre AKS e ACR

## Gestão de Segredos
- Azure Key Vault
- Variáveis seguras no Azure DevOps

## Infraestrutura
- State remoto do Terraform
- Princípio de menor privilégio

---

# 🧪 Testes Automatizados

Infraestrutura validada com Inspec-Azure:

```bash
inspec exec azure-profile
```

Testes são executados via Azure DevOps Pipeline, garantindo validação contínua do ambiente provisionado.

---

# 📊 Observabilidade e Monitoramento

## Application Insights
- Telemetria da aplicação
- Performance
- Falhas e exceções
- Availability Tests

## Azure Monitor
- Métricas de cluster
- Logs de containers
- Health checks

## Log Analytics Container Insights
- Análise de performance do AKS
- Monitoramento de pods e nodes

---

# 📈 Resultados Técnicos

✔ Pipeline CI/CD totalmente automatizado  
✔ Infraestrutura provisionada como código  
✔ Deploy contínuo em Kubernetes  
✔ Observabilidade implementada  
✔ Segurança e controle de acesso configurados  
✔ Testes automatizados de infraestrutura  

---

# 📚 Aprendizados Aplicados

- Implementação de CI/CD real em Azure DevOps
- Provisionamento de AKS com Terraform
- Integração entre ACR e AKS
- Governança e segurança em Azure
- Monitoramento de aplicações em Kubernetes
- Testes automatizados de infraestrutura

---

# 🧩 Estrutura dos Labs

O projeto está organizado em módulos progressivos:

1. Setup inicial do Azure DevOps
2. Pipeline Terraform
3. Deploy para Azure Container Registry
4. Deploy no AKS
5. Introdução ao CI/CD
6. Testes automatizados com Inspec
7. Monitoramento e Alertas

Cada etapa simula evolução de um ambiente real corporativo.

---

# ⭐ Se este projeto foi útil

Considere:
- Dar uma estrela ⭐
- Compartilhar com sua rede
- Contribuir com melhorias

---

> Este projeto simula um ambiente corporativo real com práticas modernas de DevOps utilizando Azure.
