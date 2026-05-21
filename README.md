# 🔥 Dashboard de Queimadas na Bahia (2019–2025)

## 📌 Sobre o Projeto

Este projeto tem como objetivo analisar os focos de queimadas no estado da Bahia utilizando dados disponibilizados pelo INPE entre os anos de 2019 e 2025.

O processo envolveu:

* Extração dos dados;
* Tratamento e transformação (ETL) no PostgreSQL ;
* Modelagem analítica;
* Criação de métricas utilizando DAX;
* Desenvolvimento de dashboards interativos no Power BI.

O foco principal do projeto é identificar padrões temporais, territoriais e climáticos relacionados às queimadas no estado da Bahia.

---

# 🛠 Tecnologias Utilizadas

* PostgreSQL 
* Power BI
* DAX
* Git & GitHub
* ETL
* Dados do INPE

---

# 📂 Estrutura do Projeto

```bash
Queimadas-Bahia-Analytics/
│
├── dashboard/
│   └── queimadas_dashboard.pbix
│
├── sql/
│   ├── vw_queimadas_unificadas
│   └── vw_queimadas_tratadas.sql
│   
│
├── assets/
│   ├── pagina1.png
│   ├── pagina2.png
│   ├── pagina3.png
│   ├── pagina4.png
│   └── pagina5.png
│
├── docs/
│   └── dicionario_dados.md
│
└── README.md
```

---

# 🔄 Processo ETL

Durante o processo de ETL foram realizados:

* Tratamento de valores inválidos (`-999` → `NULL`);
* Conversão de tipos de dados;
* Criação das colunas de Ano e Mês;
* Padronização dos campos;
* Construção da view na qual unifica todos as tabelas dos anos `vw_queimadas_unificadas`;
* Construção da view analítica `vw_queimadas_tratadas`;
* Preparação dos dados para análise no Power BI.

---

# 📊 Indicadores e Métricas

Os principais KPIs utilizados no dashboard foram:

* Total de Focos
* Risco Médio
* Focos de Alto Risco
* Focos Críticos
* FRP Médio
* Média de Dias sem Chuva
* Precipitação Média
* Crescimento Temporal de Queimadas

---

# 📈 Páginas do Dashboard

## 🟩 Página 1 — Visão Geral

* KPIs principais;
* Evolução temporal dos focos;
* Classificação de risco;
* Visão executiva do cenário.

---

## 🟨 Página 2 — Sazonalidade

* Análise temporal das queimadas;
* Comparação mensal entre anos;
* Relação entre risco médio e dias sem chuva.

---

## 🟦 Página 3 — Análise Territorial

* Municípios com maior concentração de focos;
* Comparação de FRP médio por bioma;
* Distribuição territorial das queimadas.

---

## 🟪 Página 4 — Exploração Detalhada

* Tabela analítica interativa;
* Segmentação por município, bioma e ano;
* Evolução temporal do município selecionado.

---

## 🟥 Página 5 — Clima e Correlação

* Relação entre precipitação, risco e focos;
* Relação entre dias sem chuva e intensidade das queimadas;
* Correlação entre variáveis climáticas.

---

# 📌 Principais Insights

* Os focos de queimadas apresentam forte comportamento sazonal;
* Períodos com menor precipitação tendem a apresentar maior concentração de focos;
* Municípios específicos concentram grande parte das ocorrências;
* Maiores períodos sem chuva estão associados ao aumento do risco de fogo;
* O FRP médio evidencia diferenças na intensidade das queimadas entre regiões e biomas.

---

# 🖼 Prévia do Dashboard

## Página 1

<img src="assets/Pagina1.jpg" width="900">

## Página 2

<img src="assets/Pagina2.jpg" width="900">

## Página 3

<img src="assets/Pagina3.jpg" width="900">

## Página 4

<img src="assets/Pagina4.jpg" width="900">

## Página 5

<img src="assets/Pagina5.jpg" width="900">

---

# 📚 Fonte dos Dados

Dados obtidos através do Programa Queimadas do INPE.

---

# 👨‍💻 Autor

Deivisson Gomes dos Santos
Graduado em Sistemas de Informação — UNEB
Focado em análise de dados, BI e engenharia de dados.
