-- =====================================================================
-- vw_queimadas_unificadas
-- Junta as tabelas anuais numa só, com colunas e tipos explícitos.
--
-- Por que não SELECT *: o UNION ALL casa colunas pela POSIÇÃO. Se uma
-- tabela tiver uma coluna a mais ou em outra ordem, o SELECT * mistura
-- dados sem dar erro. Listando as colunas, uma diferença vira erro visível.
--
-- Para incluir um ano novo: carregar bdqueimadas_AAAA e acrescentar um bloco.
-- O DROP ... CASCADE também remove vw_queimadas_tratadas; rode o script
-- dela logo depois (necessário porque as colunas mudaram de nome/tipo,
-- e CREATE OR REPLACE VIEW não permite isso).
-- =====================================================================

DROP VIEW IF EXISTS vw_queimadas_unificadas CASCADE;

CREATE VIEW vw_queimadas_unificadas AS
SELECT DataHora::timestamp AS datahora_utc, Satelite::text AS satelite, Municipio::text AS municipio,
       Bioma::text AS bioma, DiaSemChuva::numeric AS diasemchuva, Precipitacao::numeric AS precipitacao,
       RiscoFogo::numeric AS riscofogo, FRP::numeric AS frp,
       Latitude::double precision AS latitude, Longitude::double precision AS longitude
FROM bdqueimadas_2019
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2020
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2021
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2022
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2023
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2024
UNION ALL
SELECT DataHora::timestamp, Satelite::text, Municipio::text, Bioma::text, DiaSemChuva::numeric,
       Precipitacao::numeric, RiscoFogo::numeric, FRP::numeric, Latitude::double precision, Longitude::double precision
FROM bdqueimadas_2025;
-- Pais e Estado ficaram de fora: são sempre 'Brasil' e 'BAHIA' neste recorte.
