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
QueimadasINPE/
│
├── dados/                         # CSVs exportados do BDQueimadas (INPE), um por ano
│
├── sql/
│   ├── carga_tabelas.sql          # cria e carrega as tabelas bdqueimadas_AAAA
│   ├── vw_queimadas_unificadas.sql
│   └── vw_queimadas_tratadas.sql  # view consumida pelo Power BI
│
├── dashboard/
│   ├── queimadas_dashboard.pbip   # abrir este arquivo no Power BI Desktop
│   ├── queimadas_dashboard.Report/        # páginas e visuais (texto, versionável)
│   └── queimadas_dashboard.SemanticModel/ # modelo e medidas DAX em TMDL
│
├── assets/                        # prints das páginas
│
└── README.md
```

O dashboard está salvo no formato **PBIP** (Power BI Project): modelo, medidas e visuais ficam em arquivos de texto, então cada mudança aparece no histórico do Git.

---

# ▶️ Como Reproduzir

1. Crie um banco `Queimadas` no PostgreSQL.
2. Na raiz do repositório, rode os scripts na ordem:

```bash
psql -h localhost -U postgres -d Queimadas -f sql/carga_tabelas.sql
psql -h localhost -U postgres -d Queimadas -f sql/vw_queimadas_unificadas.sql
psql -h localhost -U postgres -d Queimadas -f sql/vw_queimadas_tratadas.sql
```

3. Abra `dashboard/queimadas_dashboard.pbip` no Power BI Desktop e clique em **Atualizar**.

---

# 🔄 Processo ETL

* Tabelas anuais carregadas com tipos explícitos (`carga_tabelas.sql`);
* `vw_queimadas_unificadas`: une os anos listando as colunas (sem `SELECT *`, que casa colunas pela posição);
* `vw_queimadas_tratadas`:
  * converte a data/hora de **UTC** (padrão do INPE) para o **horário da Bahia (UTC-3)**: cerca de 3,3 mil detecções mudavam de mês por causa do fuso;
  * remove 79 linhas duplicadas idênticas;
  * troca o código `-999` ("sem informação") por `NULL`;
  * cria `data`, `ano` e `mes` como inteiros/data (antes chegavam como decimais no Power BI);
  * marca o **satélite de referência** (`satelite_referencia`).

## 🛰 Por que usar o satélite de referência

O arquivo do INPE traz **todas as detecções de todos os satélites**. O mesmo fogo é detectado por vários satélites, e o conjunto de satélites muda com o tempo:

| | Linhas no arquivo | Só AQUA_M-T (referência) |
|---|---:|---:|
| 2019–2025 | 1.729.440 | **72.628** |

* O NOAA-21 começou a aparecer em 2024 (+56 mil detecções/ano);
* O GOES-19 substituiu o GOES-16 em 2025.

Somar tudo infla o total em cerca de 24 vezes e cria "tendências" que são só mudança de satélites. Por isso, como faz o próprio INPE para comparar períodos, **todas as medidas do dashboard usam apenas o AQUA_M-T**. A medida `Detecções (todos satélites)` continua disponível para quem quiser ver o volume bruto.

---

# 📊 Indicadores e Métricas

| Medida | Definição |
|---|---|
| Total Focos | Focos do satélite de referência (AQUA_M-T) |
| Detecções (todos satélites) | Todas as linhas, todos os satélites |
| Detecções por Foco | Detecções ÷ Total Focos |
| Risco Médio | Média do risco de fogo (0 a 1) nos focos |
| FRP Médio | Potência radiativa média do fogo (MW) |
| Dia Sem Chuva Médio | Média de dias sem chuva antes do foco |
| Precipitação Média | Chuva (mm) no dia e local do foco |
| Focos Alto Risco / Focos Risco Crítico / % Focos Risco Crítico | Focos por faixa de risco do INPE |
| Crescimento % | Variação contra o mesmo período do ano anterior |

Faixas de risco (INPE): Mínimo < 0,15 ≤ Baixo < 0,40 ≤ Médio < 0,70 ≤ Alto < 0,95 ≤ Crítico. Focos sem informação de risco ficam em **"Sem dado"** (antes caíam em "Mínimo" por engano).

> Atenção na leitura: o risco é medido **onde houve foco**. Ver 82,5% dos focos em risco "Crítico" mostra que o fogo acontece onde está seco, não que todo o estado esteja em risco crítico.

---

# 📈 Páginas do Dashboard

## 🟩 Página 1 — Visão Geral

* KPIs principais;
* Focos por ano;
* Focos por mês (sazonalidade);
* Focos por classificação de risco.

---

## 🟨 Página 2 — Tendência Temporal

* Focos por mês, com uma linha por ano;
* Risco de fogo médio por mês;
* Dias sem chuva médios por mês.

---

## 🟦 Página 3 — Distribuição Geográfica

* Mapa de pontos dos focos, colorido por bioma;
* Top 10 municípios por focos;
* FRP médio por bioma.

---

## 🟪 Página 4 — Ranking de Municípios

* Município com mais focos e sua fatia do total;
* Tabela com a posição de cada município no ranking;
* Filtros por ano, município, classificação de risco e bioma;
* Focos por ano do município selecionado.

---

## 🟥 Página 5 — Risco e Clima

* Focos por bioma e classificação de risco;
* Dias sem chuva, focos e FRP médio por ano;
* Risco médio e precipitação média por mês.

---

# 📌 Principais Insights

Números com o satélite de referência (AQUA_M-T):

* **Sazonalidade forte:** setembro e outubro concentram 61% dos focos do ano;
* **2021 foi o pior ano** (14.359 focos), quase o dobro de 2019 (7.371); 2025 ficou em 12.089;
* **Concentração territorial:** os 10 municípios com mais focos somam 38% do total, quase todos no oeste baiano (Cerrado), puxados por Formosa do Rio Preto (4.609);
* Períodos com menor precipitação e mais dias sem chuva coincidem com mais focos e risco mais alto;
* O FRP médio no Cerrado (~103 MW) é bem maior que na Caatinga (~61 MW) e na Mata Atlântica (~39 MW).

---

# 🖼 Prévia do Dashboard

## Visão Geral

<img src="assets/Pagina1.jpg" alt="Página Visão Geral do dashboard" width="900">

## Tendência Temporal

<img src="assets/Pagina2.jpg" alt="Página Tendência Temporal do dashboard" width="900">

## Distribuição Geográfica

<img src="assets/Pagina3.jpg" alt="Página Distribuição Geográfica do dashboard" width="900">

## Ranking de Municípios

<img src="assets/Pagina4.jpg" alt="Página Ranking de Municípios do dashboard" width="900">

## Risco e Clima

<img src="assets/Pagina5.jpg" alt="Página Risco e Clima do dashboard" width="900">

---

# 📚 Fonte dos Dados

Dados obtidos através do Programa Queimadas do INPE.

---

# 👨‍💻 Autor

Deivisson Gomes dos Santos
Graduado em Sistemas de Informação — UNEB
Focado em análise de dados, BI e engenharia de dados.
