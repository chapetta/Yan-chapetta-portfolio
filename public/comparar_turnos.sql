-- Dados de operação de um motorista, agregados e sem valores em reais.
-- Cada recorte tem sua própria escala. O total da tarde/noite equivale a 100.
-- Todos os registros da manhã usam o mesmo divisor que a tarde/noite do seu recorte.
-- Os recortes se sobrepõem. Não some as linhas de recortes diferentes.
-- A consulta é independente de tabelas externas. Compatível com MySQL 8+ e SQLite.
WITH base (recorte, turno, turnos, minutos, corridas, receita_indice) AS (
    SELECT '01_inicial', 'manha', 13, 3882, 102, 93.6737419
    UNION ALL
    SELECT '01_inicial', 'tarde_noite', 15, 3879, 103, 100.0000000
    UNION ALL
    SELECT '02_inicial_ambos', 'manha', 10, 2975, 82, 130.4596260
    UNION ALL
    SELECT '02_inicial_ambos', 'tarde_noite', 10, 2365, 59, 100.0000000
    UNION ALL
    SELECT '03_ampliado', 'manha', 29, 8312, 260, 84.1004312
    UNION ALL
    SELECT '03_ampliado', 'tarde_noite', 35, 9011, 304, 100.0000000
    UNION ALL
    SELECT '04_ampliado_ambos', 'manha', 23, 6722, 215, 110.5898136
    UNION ALL
    SELECT '04_ampliado_ambos', 'tarde_noite', 23, 5837, 207, 100.0000000
), taxas AS (
    SELECT recorte, turno, turnos, corridas,
           corridas * 60.0 / NULLIF(minutos, 0) AS corridas_h,
           receita_indice * 1.0 / NULLIF(corridas, 0) AS valor_corrida,
           receita_indice * 60.0 / NULLIF(minutos, 0) AS receita_h
    FROM base
)
SELECT m.recorte,
       m.turnos + t.turnos AS total_turnos,
       m.corridas + t.corridas AS total_corridas,
       ROUND(m.corridas_h, 2) AS corridas_h_manha,
       ROUND(t.corridas_h, 2) AS corridas_h_tarde_noite,
       ROUND(100 * (m.corridas_h / NULLIF(t.corridas_h, 0) - 1), 1) AS dif_volume_pct,
       ROUND(100 * (m.valor_corrida / NULLIF(t.valor_corrida, 0) - 1), 1) AS dif_valor_corrida_pct,
       ROUND(100 * (m.receita_h / NULLIF(t.receita_h, 0) - 1), 1) AS dif_receita_h_pct
FROM taxas AS m
JOIN taxas AS t ON m.recorte = t.recorte
WHERE m.turno = 'manha' AND t.turno = 'tarde_noite'
ORDER BY m.recorte;
