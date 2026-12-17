-- =====================================================================
-- vw_queimadas_tratadas
-- View analítica consumida pelo Power BI (uma linha por detecção de foco).
--
-- O que ela faz:
--   1. Converte DataHora de UTC para o horário da Bahia (UTC-3). Sem isso,
--      focos detectados entre 21h e 0h locais caíam no dia (ou mês/ano)
--      seguinte.
--   2. Remove linhas duplicadas idênticas (há 79 no export do INPE).
--   3. Troca o código -999 ("sem informação") por NULL.
--   4. Marca o satélite de referência (AQUA_M-T).
--
-- Sobre o satélite de referência:
--   Cada foco é detectado por vários satélites, e o conjunto de satélites
--   muda com o tempo (ex.: NOAA-21 entrou em 2024; GOES-19 substituiu o
--   GOES-16 em 2025). Somar todos conta o mesmo fogo várias vezes e cria
--   "tendências" que são só mudança de satélite. O INPE usa o AQUA_M-T
--   (passagem da tarde) como série de referência para comparar períodos,
--   por isso o dashboard usa satelite_referencia = true nas medidas.
-- =====================================================================

DROP VIEW IF EXISTS vw_queimadas_tratadas;

CREATE VIEW vw_queimadas_tratadas AS
WITH base AS (
    SELECT DISTINCT
        (datahora_utc AT TIME ZONE 'UTC') AT TIME ZONE 'America/Bahia' AS datahora,
        satelite,
        municipio,
        bioma,
        NULLIF(diasemchuva, -999)  AS diasemchuva,
        NULLIF(precipitacao, -999) AS precipitacao,
        NULLIF(riscofogo, -999)    AS riscofogo,
        NULLIF(frp, -999)          AS frp,
        latitude,
        longitude
    FROM vw_queimadas_unificadas
)
SELECT
    datahora,
    datahora::date                             AS data,
    EXTRACT(YEAR  FROM datahora)::int          AS ano,
    EXTRACT(MONTH FROM datahora)::int          AS mes,
    satelite,
    (satelite = 'AQUA_M-T')                    AS satelite_referencia,
    municipio,
    bioma,
    diasemchuva::int                           AS diasemchuva,
    precipitacao::double precision             AS precipitacao,
    riscofogo::double precision                AS riscofogo,
    frp::double precision                      AS frp,
    latitude,
    longitude
FROM base
-- Focos do fim da noite de 31/12/2018 (horário local) vêm no arquivo de 2019
-- porque em UTC já era 2019. Ficam fora para o recorte ser 2019–2025.
WHERE datahora >= DATE '2019-01-01';
