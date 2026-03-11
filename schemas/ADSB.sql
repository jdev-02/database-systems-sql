CREATE TABLE ICAO_UNIQUE AS
SELECT DISTINCT icao
FROM ADSB_RAW;

CREATE sequence icao_seq start with 1 increment by 1;

CREATE TABLE ICAO_KEYED AS
SELECT ICAO_SEQ.NEXTVAL AS ICAO_ID,
       icao
FROM ICAO_UNIQUE;
select * from icao_unique;
