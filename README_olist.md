# 📦 Olist E-commerce Analytics — Sales & Customer Experience

> Análise completa do e-commerce brasileiro Olist utilizando **MySQL**, **Python** e **Power BI**, respondendo perguntas reais de negócio sobre vendas, logística e satisfação do cliente.



## 🎯 Objetivo

Transformar dados brutos de pedidos em **insights acionáveis** para gestores de e-commerce, respondendo:

- Qual o faturamento total e como ele evolui ao longo do tempo?
- Quais categorias e estados geram mais receita?
- Os pedidos chegam no prazo? Quais regiões sofrem mais atraso?
- Qual a satisfação dos clientes por categoria de produto?
- Quais métodos de pagamento dominam?

---

## 📊 Dashboards

### Página 1 — Sales Analytics
Foco em performance comercial e operacional.

| KPI | Valor |
|---|---|
| Total de Pedidos | 99 mil |
| Faturamento Total | R$ 15,84 Mi |
| Ticket Médio | R$ 160,58 |
| Total Itens Vendidos | 113 mil |

**Visuais:**
- Faturamento total por mês (linha)
- Faturamento por estado — Top 10 (barras)
- Top 5/10 categorias por faturamento (barras horizontais com filtro dinâmico)
- Meios de pagamento (colunas)

---

### Página 2 — Customer Experience
Foco em satisfação e qualidade da entrega.

| KPI | Valor |
|---|---|
| Nota Média | 4,09 / 5 |
| Total de Avaliações | 99 mil |
| % Pedidos com Atraso | 8% |
| Média de Dias para Entrega | 12,5 dias |

**Visuais:**
- Nota média por categoria de produto (barras)
- Distribuição das notas 1 a 5 (colunas)
- % de atraso por mês (linha)
- % de atraso por estado (barras)

---

## 🔍 Principais Insights

**Vendas:**
- **SP concentra ~36% do faturamento total** — quase 3x maior que RJ em segundo lugar
- **Beleza & Saúde** é a categoria campeã, seguida de Relógios/Presentes e Cama/Mesa/Banho
- **Cartão de crédito** representa a grande maioria dos pagamentos
- Crescimento consistente ao longo do período com pico de vendas em meados do ano

**Customer Experience:**
- **92% dos pedidos são entregues no prazo** — operação logística eficiente
- Estados do **Norte e Nordeste (MA, AL, RO)** concentram os maiores índices de atraso
- Nota média de **4,09/5** com nota 5 sendo de longe a mais frequente
- A satisfação se mantém estável mesmo em períodos de queda de volume — sinal de qualidade operacional consistente

---

## 🗃️ Modelo de Dados

Estrutura em **esquema estrela** com `olist_order_items` como tabela fato central:

```
product_category ──── products ──── fOrderItems ──── sellers
                                          │
                                       orders
                                     /    │    \
                              customers reviews payments
```

---

## 🛠️ Tecnologias

| Ferramenta | Uso |
|---|---|
| **MySQL** | Armazenamento e análise dos dados |
| **Python (pandas + sqlalchemy)** | Importação dos CSVs para o banco |
| **Power BI** | Modelagem, DAX e visualização |
| **DAX** | Medidas calculadas para KPIs |
| **Power Query** | Limpeza e transformação dos dados |

---

## 📁 Estrutura do Repositório

```
olist-ecommerce-analytics/
│
├── 📁 sql/
│   ├── criar_tabelas.sql       # Criação do schema no MySQL
│   └── analise_olist.sql       # Queries de análise (8 análises)
│
├── 📁 img/
│   ├── dashboard_Costumer Experience OLIST.png     # Print do Customer Experience
│   └── dashboard_Sales Analytics OLIST.png         # Print do Sales Analytics
├── importar_olist.py           # Script de importação CSV → MySQL
├── projeto_olist_pbi.pbix      # Arquivo Power BI
└── README.md
```

---

## ▶️ Como Reproduzir

**1. Clone o repositório**
```bash
git clone https://github.com/seu-usuario/olist-ecommerce-analytics.git
```

**2. Baixe o dataset**

Acesse [Olist Dataset no Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) e coloque os CSVs na pasta `/DATA`.

**3. Crie o banco de dados**
```bash
# No MySQL Workbench, execute:
sql/criar_tabelas.sql
```

**4. Importe os dados**
```bash
# Adicione sua senha MySQL no script antes de executar
python importar_olist.py
```

**5. Abra o Power BI**

Abra `projeto_olist_pbi.pbix` e atualize a conexão com seu MySQL local.

---

## 📈 Análises SQL

O arquivo `analise_olist.sql` contém 8 análises cobrindo:

1. Faturamento total e ticket médio
2. Faturamento por mês
3. Top 10 estados por faturamento
4. Taxa de atraso nas entregas
5. Média de dias de atraso por estado
6. Nota média de avaliação geral
7. Top 10 categorias por faturamento
8. Nota média por categoria de produto

---


