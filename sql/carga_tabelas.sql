-- =====================================================================
-- Criação e carga das tabelas brutas (uma por ano), a partir dos CSVs
-- exportados do BDQueimadas/INPE que estão na pasta dados/.
--
-- Rode com o psql a partir da raiz do repositório:
--   psql -h localhost -U postgres -d Queimadas -f sql/carga_tabelas.sql
--
-- Ordem completa:
--   1. sql/carga_tabelas.sql
--   2. sql/vw_queimadas_unificadas.sql
--   3. sql/vw_queimadas_tratadas.sql
--
-- Observações sobre o CSV do INPE:
--   * DataHora está em UTC (horário de Greenwich), não no horário local.
--   * -999 é o código do INPE para "sem informação" em DiaSemChuva e RiscoFogo.
--   * FRP vem vazio quando o satélite não mede FRP.
-- =====================================================================

DO $$
DECLARE
    ano int;
BEGIN
    FOR ano IN 2019..2025 LOOP
        EXECUTE format($f$
            CREATE TABLE IF NOT EXISTS bdqueimadas_%s (
                DataHora      timestamp,
                Satelite      text,
                Pais          text,
                Estado        text,
                Municipio     text,
                Bioma         text,
                DiaSemChuva   numeric,
                Precipitacao  numeric,
                RiscoFogo     numeric,
                FRP           numeric,
                Latitude      double precision,
                Longitude     double precision
            )$f$, ano);
        EXECUTE format('TRUNCATE bdqueimadas_%s', ano);
    END LOOP;
END $$;

-- \copy lê o arquivo na máquina de quem roda o psql (não no servidor).
\copy bdqueimadas_2019 FROM 'dados/bdqueimadas_2019.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2020 FROM 'dados/bdqueimadas_2020.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2021 FROM 'dados/bdqueimadas_2021.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2022 FROM 'dados/bdqueimadas_2022.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2023 FROM 'dados/bdqueimadas_2023.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2024 FROM 'dados/bdqueimadas_2024.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bdqueimadas_2025 FROM 'dados/bdqueimadas_2025.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
