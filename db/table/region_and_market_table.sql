CREATE TABLE IF NOT EXISTS hs.region_and_market (
    id BIGINT NOT NULL GENERATED ALWAYS AS IDENTITY (INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1),
    region VARCHAR(255),
    area_code BIGINT,
    market VARCHAR(255),
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

INSERT INTO hs.region_and_market (market, area_code, region)
SELECT DISTINCT market, CAST(SUBSTRING(region, 1, 3) AS BIGINT) AS area_code,
                SUBSTRING(region, 5) AS region
FROM (VALUES
          ('PHX', '101 West'),
          ('NAZ', '101 West'),
          ('ABQ', '102 West'),
          ('TUS', '102 West'),
          ('BOI', '103 West'),
          ('POR', '103 West'),
          ('RNO', '103 West'),
          ('KIN', '104 West'),
          ('LAS', '104 West'),
          ('COS', '105 West'),
          ('DEN', '105 West'),
          ('HOU', '201 Central'),
          ('GRB', '202 Central'),
          ('MAD', '202 Central'),
          ('MKE', '202 Central'),
          ('MSP', '202 Central'),
          ('KCI', '203 Central'),
          ('OKC', '203 Central'),
          ('TUL', '203 Central'),
          ('AUS', '204 Central'),
          ('SAT', '204 Central'),
          ('CLT', '301 East'),
          ('NSH', '301 East'),
          ('ORL', '301 East'),
          ('DET', '302 East'),
          ('GRR', '302 East'),
          ('CLB', '303 East'),
          ('IND', '303 East')
     ) AS temp_table(market, region);

INSERT INTO hs.region_and_market(area_code, region, market)
VALUES('304','East','ATL');
INSERT INTO hs.region_and_market (area_code, region, market)
VALUES
    (101, 'West', 'AGD'),
    (101, 'West', 'FLG'),
    (102, 'West', 'SFE'),
    (102, 'West', 'SRV'),
    (104, 'West', 'LKH'),
    (302, 'East', 'LAN');
