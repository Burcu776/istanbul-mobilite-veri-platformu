
-- Oturum 2 ödevi | Görev 1: trafik verisinin Ocak dosyası bronze katmanına
-- ___ yazan iki yeri doldurun, kaydedin ve DuckDB'de çalıştırın: .read sql/bronze/trafik.sql

DROP TABLE IF EXISTS lake.bronze.trafik;

CREATE TABLE lake.bronze.trafik
PARTITIONED BY (month(DATE_TIME)) AS
SELECT * EXCLUDE (filename),
       parse_filename(filename) AS _kaynak_dosya,
       now() AS _yukleme_zamani
FROM read_csv('veri/trafik_2024_01.csv.gz', filename = true);

-- Kontrol: satır sayısı
SELECT count(*) AS satir FROM lake.bronze.trafik;
