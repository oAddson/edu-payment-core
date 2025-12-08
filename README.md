

# 🎓 Edu Payment Core

API REST e GraphQL desenvolvida em **Ruby on Rails** para gestão de planos de pagamento educacionais. O sistema gerencia responsáveis financeiros, centros de custo, planos de pagamento, cobranças e baixas de pagamentos.

---

## 🚀 Tecnologias

- **Linguagem:** Ruby 3.3.8  
- **Framework:** Rails 8.1.1 (API Only)  
- **Banco de Dados:** PostgreSQL  
- **Infraestrutura:** Docker & Docker Compose  
- **Testes:** RSpec, FactoryBot, Faker  
- **Extras:** GraphQL, Blueprinter, Service Objects  

---

## 🛠️ Instalação e Execução

### Pré-requisitos

- Docker
- Docker Compose

### 1. Clonar o repositório

```bash
git clone git@github.com:oAddson/edu-payment-core.git
cd edu-payment-core
````

### 2. Subir a aplicação

Este comando irá baixar as imagens, instalar as gems e subir os containers (API e Banco de Dados):

```bash
docker compose up --build
```

### 3. Configurar o Banco de Dados

Em outro terminal, execute:

```bash
docker compose exec api bin/rails db:create db:migrate
```

A API estará disponível em:
👉 `http://localhost:3000`

---

## 🧪 Rodando os Testes

O projeto possui uma suíte completa de testes automatizados (unitários, integração/request e services).

Para rodar os testes:

```bash
docker compose exec api sh -c "RAILS_ENV=test bundle exec rspec spec/"
```

---

## 🔌 Consumindo a API

A API segue o padrão **camelCase** tanto para entrada (JSON body) quanto para saída das respostas.

---

## 📂 Postman Collection

Para facilitar os testes manuais das rotas REST, importe o arquivo:

```
docs/Rails Tech Test API.postman_collection.json
```

### Principais Rotas

* `POST /payment_plans`
* `GET /payment_plans/:id`
* `POST /charges/:id/payments`
* `GET /financial_responsibles/:id/payment_plans`

---

## ⚛️ GraphQL

A aplicação expõe uma API GraphQL completa.

### Endpoints

* **GraphQL:** `http://localhost:3000/graphql`
* **Playground (GraphiQL):** `http://localhost:3000/graphiql`

---

## 📌 Exemplos de Queries e Mutations

### 1. Criar um Plano de Pagamento (Mutation)

```graphql
mutation {
  createPaymentPlan(input: {
    responsavelId: 1, 
    centroDeCustoId: 1, 
    cobrancas: [
      { valor: 500.00, dataVencimento: "2025-10-10", metodoPagamento: "BOLETO" },
      { valor: 500.00, dataVencimento: "2025-11-10", metodoPagamento: "PIX" }
    ]
  }) {
    paymentPlan {
      id
      totalAmount
      charges {
        id
        amount
        status
      }
    }
    errors
  }
}
```

---

### 2. Registrar um Pagamento (Mutation)

```graphql
mutation {
  registerPayment(
    chargeId: 1, 
    valor: 500.00, 
    dataPagamento: "2025-10-10"
  ) {
    payment {
      id
      amount
      paymentDate
    }
    errors
  }
}
```

---

### 3. Consultar Responsável e seus Planos (Query)

```graphql
query {
  financialResponsibles {
    id
    name
    paymentPlans {
      id
      totalAmount
      charges {
        amount
        isOverdue
        status
      }
    }
  }
}
```
