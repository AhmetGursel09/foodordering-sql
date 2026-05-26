--------------------------------------------------------
--  File created - Çarşamba-Mayıs-20-2026   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Sequence SEQ_KATEGORI
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_KATEGORI"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 6 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_LOG
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_LOG"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 4 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_MUSTERI
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_MUSTERI"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 4 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_ODEME
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_ODEME"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 4 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_RESTORAN
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_RESTORAN"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 4 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_SIPARIS
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_SIPARIS"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 4 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_SIPARISDETAY
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_SIPARISDETAY"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 7 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Sequence SEQ_URUN
--------------------------------------------------------

   CREATE SEQUENCE  "SEQ_URUN"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 7 NOCACHE  NOORDER  NOCYCLE ;
--------------------------------------------------------
--  DDL for Table KATEGORI
--------------------------------------------------------

  CREATE TABLE "KATEGORI" 
   (	"KATEGORI_ID" NUMBER, 
	"KATEGORI_ADI" VARCHAR2(80)
   ) ;
--------------------------------------------------------
--  DDL for Table KUPON
--------------------------------------------------------

  CREATE TABLE "KUPON" 
   (	"KUPON_KODU" VARCHAR2(30), 
	"ACIKLAMA" VARCHAR2(200), 
	"INDIRIM_ORANI" NUMBER(5,2), 
	"SON_KULLANMA" DATE, 
	"AKTIF" NUMBER(1,0) DEFAULT 1
   ) ;
--------------------------------------------------------
--  DDL for Table LOGTABLO
--------------------------------------------------------

  CREATE TABLE "LOGTABLO" 
   (	"LOG_ID" NUMBER, 
	"ACIKLAMA" VARCHAR2(300), 
	"LOG_TARIH" DATE DEFAULT SYSDATE
   ) ;
--------------------------------------------------------
--  DDL for Table MUSTERI
--------------------------------------------------------

  CREATE TABLE "MUSTERI" 
   (	"MUSTERI_ID" NUMBER, 
	"ISIM" VARCHAR2(100), 
	"EMAIL" VARCHAR2(150), 
	"TELEFON" VARCHAR2(20), 
	"ADRES" VARCHAR2(250), 
	"KAYIT_TARIHI" DATE DEFAULT SYSDATE
   ) ;
--------------------------------------------------------
--  DDL for Table ODEME
--------------------------------------------------------

  CREATE TABLE "ODEME" 
   (	"ODEME_ID" NUMBER, 
	"SIPARIS_ID" NUMBER, 
	"ODEME_TARIHI" DATE DEFAULT SYSDATE, 
	"ODENEN_TUTAR" NUMBER(10,2), 
	"ODEME_YONTEMI" VARCHAR2(30) DEFAULT 'KART', 
	"KART_SON4" VARCHAR2(4)
   ) ;
--------------------------------------------------------
--  DDL for Table RESTORAN
--------------------------------------------------------

  CREATE TABLE "RESTORAN" 
   (	"RESTORAN_ID" NUMBER, 
	"ISIM" VARCHAR2(120), 
	"ADRES" VARCHAR2(250), 
	"TELEFON" VARCHAR2(20), 
	"DURUM" VARCHAR2(20) DEFAULT 'ACIK', 
	"KOMISYON_ORANI" NUMBER(5,2) DEFAULT 0.25
   ) ;
--------------------------------------------------------
--  DDL for Table SIPARIS
--------------------------------------------------------

  CREATE TABLE "SIPARIS" 
   (	"SIPARIS_ID" NUMBER, 
	"MUSTERI_ID" NUMBER, 
	"RESTORAN_ID" NUMBER, 
	"KUPON_KODU" VARCHAR2(30), 
	"SIPARIS_TARIHI" DATE DEFAULT SYSDATE, 
	"TOPLAM_TUTAR" NUMBER(10,2) DEFAULT 0, 
	"SIPARIS_DURUMU" VARCHAR2(30) DEFAULT 'OLUSTURULDU'
   ) ;
--------------------------------------------------------
--  DDL for Table SIPARISDETAY
--------------------------------------------------------

  CREATE TABLE "SIPARISDETAY" 
   (	"SIPARISDETAY_ID" NUMBER, 
	"SIPARIS_ID" NUMBER, 
	"URUN_ID" NUMBER, 
	"ADET" NUMBER, 
	"FIYAT" NUMBER(10,2) DEFAULT 0, 
	"KOMISYON" NUMBER(10,2) DEFAULT 0, 
	"YORUM" VARCHAR2(500), 
	"PUAN" NUMBER(1,0), 
	"DURUM" VARCHAR2(30) DEFAULT 'HAZIRLANIYOR', 
	"GUNCELLEME_TARIHI" DATE DEFAULT SYSDATE
   ) ;
--------------------------------------------------------
--  DDL for Table URUN
--------------------------------------------------------

  CREATE TABLE "URUN" 
   (	"URUN_ID" NUMBER, 
	"RESTORAN_ID" NUMBER, 
	"KATEGORI_ID" NUMBER, 
	"AD" VARCHAR2(120), 
	"FIYAT" NUMBER(10,2), 
	"AKTIF" NUMBER(1,0) DEFAULT 1
   ) ;
--------------------------------------------------------
--  DDL for View VW_GUNLUK_CIRO
--------------------------------------------------------

  CREATE OR REPLACE FORCE VIEW "VW_GUNLUK_CIRO" ("TARIH", "SIPARIS_SAYISI", "GUNLUK_CIRO") AS 
  SELECT TRUNC(SIPARIS_TARIHI) AS TARIH,
       COUNT(*) AS SIPARIS_SAYISI,
       SUM(TOPLAM_TUTAR) AS GUNLUK_CIRO
FROM SIPARIS
GROUP BY TRUNC(SIPARIS_TARIHI)
;
--------------------------------------------------------
--  DDL for View VW_MUSTERI_SIPARIS
--------------------------------------------------------

  CREATE OR REPLACE FORCE VIEW "VW_MUSTERI_SIPARIS" ("MUSTERI_ADI", "EMAIL", "RESTORAN_ADI", "SIPARIS_ID", "SIPARIS_TARIHI", "SIPARIS_DURUMU", "TOPLAM_TUTAR") AS 
  SELECT m.ISIM AS MUSTERI_ADI,
       m.EMAIL,
       r.ISIM AS RESTORAN_ADI,
       s.SIPARIS_ID,
       s.SIPARIS_TARIHI,
       s.SIPARIS_DURUMU,
       s.TOPLAM_TUTAR
FROM SIPARIS s
JOIN MUSTERI m ON m.MUSTERI_ID = s.MUSTERI_ID
JOIN RESTORAN r ON r.RESTORAN_ID = s.RESTORAN_ID
;
--------------------------------------------------------
--  DDL for View VW_RESTORAN_URUNLERI
--------------------------------------------------------

  CREATE OR REPLACE FORCE VIEW "VW_RESTORAN_URUNLERI" ("RESTORAN_ADI", "KATEGORI_ADI", "URUN_ADI", "FIYAT", "DURUM") AS 
  SELECT r.ISIM AS RESTORAN_ADI,
       k.KATEGORI_ADI,
       u.AD AS URUN_ADI,
       u.FIYAT,
       CASE u.AKTIF WHEN 1 THEN 'AKTIF' ELSE 'PASIF' END AS DURUM
FROM URUN u
JOIN RESTORAN r ON r.RESTORAN_ID = u.RESTORAN_ID
LEFT JOIN KATEGORI k ON k.KATEGORI_ID = u.KATEGORI_ID
;
--------------------------------------------------------
--  DDL for View VW_YORUM_PUAN
--------------------------------------------------------

  CREATE OR REPLACE FORCE VIEW "VW_YORUM_PUAN" ("SIPARIS_ID", "URUN_ADI", "RESTORAN_ADI", "MUSTERI_ADI", "YORUM", "PUAN", "SIPARIS_TARIHI") AS 
  SELECT sd.SIPARIS_ID,
       u.AD AS URUN_ADI,
       r.ISIM AS RESTORAN_ADI,
       m.ISIM AS MUSTERI_ADI,
       sd.YORUM,
       sd.PUAN,
       s.SIPARIS_TARIHI
FROM SIPARISDETAY sd
JOIN SIPARIS s ON s.SIPARIS_ID = sd.SIPARIS_ID
JOIN MUSTERI m ON m.MUSTERI_ID = s.MUSTERI_ID
JOIN URUN u ON u.URUN_ID = sd.URUN_ID
JOIN RESTORAN r ON r.RESTORAN_ID = u.RESTORAN_ID
WHERE sd.YORUM IS NOT NULL OR sd.PUAN IS NOT NULL
;
REM INSERTING into KATEGORI
SET DEFINE OFF;
Insert into KATEGORI (KATEGORI_ID,KATEGORI_ADI) values ('1','Burger');
Insert into KATEGORI (KATEGORI_ID,KATEGORI_ADI) values ('2','Pizza');
Insert into KATEGORI (KATEGORI_ID,KATEGORI_ADI) values ('3','Doner');
Insert into KATEGORI (KATEGORI_ID,KATEGORI_ADI) values ('4','Tatli');
Insert into KATEGORI (KATEGORI_ID,KATEGORI_ADI) values ('5','Icecek');
REM INSERTING into KUPON
SET DEFINE OFF;
Insert into KUPON (KUPON_KODU,ACIKLAMA,INDIRIM_ORANI,SON_KULLANMA,AKTIF) values ('MERHABA10','Yeni kullanici indirimi','0,1',to_date('19/06/2026','DD/MM/RRRR'),'1');
REM INSERTING into LOGTABLO
SET DEFINE OFF;
Insert into LOGTABLO (LOG_ID,ACIKLAMA,LOG_TARIH) values ('1','Yeni siparis eklendi. Siparis ID: 1',to_date('20/05/2026','DD/MM/RRRR'));
Insert into LOGTABLO (LOG_ID,ACIKLAMA,LOG_TARIH) values ('2','Yeni siparis eklendi. Siparis ID: 2',to_date('20/05/2026','DD/MM/RRRR'));
Insert into LOGTABLO (LOG_ID,ACIKLAMA,LOG_TARIH) values ('3','Yeni siparis eklendi. Siparis ID: 3',to_date('20/05/2026','DD/MM/RRRR'));
REM INSERTING into MUSTERI
SET DEFINE OFF;
Insert into MUSTERI (MUSTERI_ID,ISIM,EMAIL,TELEFON,ADRES,KAYIT_TARIHI) values ('1','Ahmet Gursel','ahmet@example.com','5551234567','Kutahya Merkez',to_date('20/05/2026','DD/MM/RRRR'));
Insert into MUSTERI (MUSTERI_ID,ISIM,EMAIL,TELEFON,ADRES,KAYIT_TARIHI) values ('2','Mehmet Yilmaz','mehmet@example.com','5552223344','Istanbul Kadikoy',to_date('20/05/2026','DD/MM/RRRR'));
Insert into MUSTERI (MUSTERI_ID,ISIM,EMAIL,TELEFON,ADRES,KAYIT_TARIHI) values ('3','Zeynep Demir','zeynep@example.com','5553334455','Istanbul Uskudar',to_date('20/05/2026','DD/MM/RRRR'));
REM INSERTING into ODEME
SET DEFINE OFF;
Insert into ODEME (ODEME_ID,SIPARIS_ID,ODEME_TARIHI,ODENEN_TUTAR,ODEME_YONTEMI,KART_SON4) values ('1','1',to_date('20/05/2026','DD/MM/RRRR'),'207','KART','1234');
Insert into ODEME (ODEME_ID,SIPARIS_ID,ODEME_TARIHI,ODENEN_TUTAR,ODEME_YONTEMI,KART_SON4) values ('2','2',to_date('20/05/2026','DD/MM/RRRR'),'265','ONLINE',null);
Insert into ODEME (ODEME_ID,SIPARIS_ID,ODEME_TARIHI,ODENEN_TUTAR,ODEME_YONTEMI,KART_SON4) values ('3','3',to_date('20/05/2026','DD/MM/RRRR'),'500','KART','5678');
REM INSERTING into RESTORAN
SET DEFINE OFF;
Insert into RESTORAN (RESTORAN_ID,ISIM,ADRES,TELEFON,DURUM,KOMISYON_ORANI) values ('1','Pizza Sarayi','Kutahya Merkez','02742223344','ACIK','0,25');
Insert into RESTORAN (RESTORAN_ID,ISIM,ADRES,TELEFON,DURUM,KOMISYON_ORANI) values ('2','Burger Evi','Istanbul Kadikoy','02163334455','ACIK','0,25');
Insert into RESTORAN (RESTORAN_ID,ISIM,ADRES,TELEFON,DURUM,KOMISYON_ORANI) values ('3','Donerci Ali','Istanbul Uskudar','02165556677','ACIK','0,25');
REM INSERTING into SIPARIS
SET DEFINE OFF;
Insert into SIPARIS (SIPARIS_ID,MUSTERI_ID,RESTORAN_ID,KUPON_KODU,SIPARIS_TARIHI,TOPLAM_TUTAR,SIPARIS_DURUMU) values ('1','1','1','MERHABA10',to_date('20/05/2026','DD/MM/RRRR'),'207','HAZIRLANIYOR');
Insert into SIPARIS (SIPARIS_ID,MUSTERI_ID,RESTORAN_ID,KUPON_KODU,SIPARIS_TARIHI,TOPLAM_TUTAR,SIPARIS_DURUMU) values ('2','2','2',null,to_date('20/05/2026','DD/MM/RRRR'),'265','HAZIRLANIYOR');
Insert into SIPARIS (SIPARIS_ID,MUSTERI_ID,RESTORAN_ID,KUPON_KODU,SIPARIS_TARIHI,TOPLAM_TUTAR,SIPARIS_DURUMU) values ('3','3','3',null,to_date('20/05/2026','DD/MM/RRRR'),'500','HAZIRLANIYOR');
REM INSERTING into SIPARISDETAY
SET DEFINE OFF;
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('1','1','1','1','180','45','Lezzetli ve hizli geldi','5','TESLIM_EDILDI',to_date('20/05/2026','DD/MM/RRRR'));
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('2','1','2','2','50','12,5',null,null,'HAZIRLANIYOR',to_date('20/05/2026','DD/MM/RRRR'));
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('3','2','3','1','220','55','Guzeldi','4','TESLIM_EDILDI',to_date('20/05/2026','DD/MM/RRRR'));
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('4','2','4','1','45','11,25',null,null,'HAZIRLANIYOR',to_date('20/05/2026','DD/MM/RRRR'));
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('5','3','5','2','380','95',null,null,'HAZIRLANIYOR',to_date('20/05/2026','DD/MM/RRRR'));
Insert into SIPARISDETAY (SIPARISDETAY_ID,SIPARIS_ID,URUN_ID,ADET,FIYAT,KOMISYON,YORUM,PUAN,DURUM,GUNCELLEME_TARIHI) values ('6','3','6','1','120','30',null,null,'HAZIRLANIYOR',to_date('20/05/2026','DD/MM/RRRR'));
REM INSERTING into URUN
SET DEFINE OFF;
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('1','1','2','Karisik Pizza','180','1');
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('2','1','5','Ayran','25','1');
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('3','2','1','Double Burger','220','1');
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('4','2','5','Kola','45','1');
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('5','3','3','Et Doner','190','1');
Insert into URUN (URUN_ID,RESTORAN_ID,KATEGORI_ID,AD,FIYAT,AKTIF) values ('6','3','4','Kunefe','120','1');
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_ADET_KONTROL
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_ADET_KONTROL" 
BEFORE INSERT OR UPDATE ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.ADET <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Adet 0 veya daha kucuk olamaz.');
    END IF;
END;

/
ALTER TRIGGER "TRG_DETAY_ADET_KONTROL" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_DURUM_TARIH
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_DURUM_TARIH" 
BEFORE INSERT OR UPDATE OF DURUM ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.DURUM IS NULL THEN
        :NEW.DURUM := 'HAZIRLANIYOR';
    END IF;
    :NEW.GUNCELLEME_TARIHI := SYSDATE;
END;

/
ALTER TRIGGER "TRG_DETAY_DURUM_TARIH" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_FIYAT_KOMISYON
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_FIYAT_KOMISYON" 
BEFORE INSERT OR UPDATE OF URUN_ID, ADET ON SIPARISDETAY
FOR EACH ROW
DECLARE
    v_birim_fiyat URUN.FIYAT%TYPE;
    v_komisyon_orani RESTORAN.KOMISYON_ORANI%TYPE;
BEGIN
    SELECT u.FIYAT, r.KOMISYON_ORANI
    INTO v_birim_fiyat, v_komisyon_orani
    FROM URUN u
    JOIN RESTORAN r ON r.RESTORAN_ID = u.RESTORAN_ID
    WHERE u.URUN_ID = :NEW.URUN_ID;

    :NEW.FIYAT := v_birim_fiyat * :NEW.ADET;
    :NEW.KOMISYON := :NEW.FIYAT * v_komisyon_orani;
END;

/
ALTER TRIGGER "TRG_DETAY_FIYAT_KOMISYON" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_KATEGORI_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_KATEGORI_ID" 
BEFORE INSERT ON KATEGORI
FOR EACH ROW
BEGIN
    IF :NEW.KATEGORI_ID IS NULL THEN
        SELECT SEQ_KATEGORI.NEXTVAL INTO :NEW.KATEGORI_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_KATEGORI_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_LOG_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_LOG_ID" 
BEFORE INSERT ON LOGTABLO
FOR EACH ROW
BEGIN
    IF :NEW.LOG_ID IS NULL THEN
        SELECT SEQ_LOG.NEXTVAL INTO :NEW.LOG_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_LOG_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_MUSTERI_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_MUSTERI_ID" 
BEFORE INSERT ON MUSTERI
FOR EACH ROW
BEGIN
    IF :NEW.MUSTERI_ID IS NULL THEN
        SELECT SEQ_MUSTERI.NEXTVAL INTO :NEW.MUSTERI_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_MUSTERI_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_ODEME_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_ODEME_ID" 
BEFORE INSERT ON ODEME
FOR EACH ROW
BEGIN
    IF :NEW.ODEME_ID IS NULL THEN
        SELECT SEQ_ODEME.NEXTVAL INTO :NEW.ODEME_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_ODEME_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_ODEME_KONTROL
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_ODEME_KONTROL" 
BEFORE INSERT OR UPDATE ON ODEME
FOR EACH ROW
BEGIN
    IF :NEW.ODENEN_TUTAR < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Odeme tutari negatif olamaz.');
    END IF;
END;

/
ALTER TRIGGER "TRG_ODEME_KONTROL" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_RESTORAN_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_RESTORAN_ID" 
BEFORE INSERT ON RESTORAN
FOR EACH ROW
BEGIN
    IF :NEW.RESTORAN_ID IS NULL THEN
        SELECT SEQ_RESTORAN.NEXTVAL INTO :NEW.RESTORAN_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_RESTORAN_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARISDETAY_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARISDETAY_ID" 
BEFORE INSERT ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.SIPARISDETAY_ID IS NULL THEN
        SELECT SEQ_SIPARISDETAY.NEXTVAL INTO :NEW.SIPARISDETAY_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_SIPARISDETAY_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARIS_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARIS_ID" 
BEFORE INSERT ON SIPARIS
FOR EACH ROW
BEGIN
    IF :NEW.SIPARIS_ID IS NULL THEN
        SELECT SEQ_SIPARIS.NEXTVAL INTO :NEW.SIPARIS_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_SIPARIS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARIS_LOG
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARIS_LOG" 
AFTER INSERT ON SIPARIS
FOR EACH ROW
BEGIN
    INSERT INTO LOGTABLO (ACIKLAMA)
    VALUES ('Yeni siparis eklendi. Siparis ID: ' || :NEW.SIPARIS_ID);
END;

/
ALTER TRIGGER "TRG_SIPARIS_LOG" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_URUN_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_URUN_ID" 
BEFORE INSERT ON URUN
FOR EACH ROW
BEGIN
    IF :NEW.URUN_ID IS NULL THEN
        SELECT SEQ_URUN.NEXTVAL INTO :NEW.URUN_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_URUN_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_KATEGORI_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_KATEGORI_ID" 
BEFORE INSERT ON KATEGORI
FOR EACH ROW
BEGIN
    IF :NEW.KATEGORI_ID IS NULL THEN
        SELECT SEQ_KATEGORI.NEXTVAL INTO :NEW.KATEGORI_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_KATEGORI_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_LOG_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_LOG_ID" 
BEFORE INSERT ON LOGTABLO
FOR EACH ROW
BEGIN
    IF :NEW.LOG_ID IS NULL THEN
        SELECT SEQ_LOG.NEXTVAL INTO :NEW.LOG_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_LOG_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_MUSTERI_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_MUSTERI_ID" 
BEFORE INSERT ON MUSTERI
FOR EACH ROW
BEGIN
    IF :NEW.MUSTERI_ID IS NULL THEN
        SELECT SEQ_MUSTERI.NEXTVAL INTO :NEW.MUSTERI_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_MUSTERI_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_ODEME_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_ODEME_ID" 
BEFORE INSERT ON ODEME
FOR EACH ROW
BEGIN
    IF :NEW.ODEME_ID IS NULL THEN
        SELECT SEQ_ODEME.NEXTVAL INTO :NEW.ODEME_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_ODEME_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_ODEME_KONTROL
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_ODEME_KONTROL" 
BEFORE INSERT OR UPDATE ON ODEME
FOR EACH ROW
BEGIN
    IF :NEW.ODENEN_TUTAR < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Odeme tutari negatif olamaz.');
    END IF;
END;

/
ALTER TRIGGER "TRG_ODEME_KONTROL" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_RESTORAN_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_RESTORAN_ID" 
BEFORE INSERT ON RESTORAN
FOR EACH ROW
BEGIN
    IF :NEW.RESTORAN_ID IS NULL THEN
        SELECT SEQ_RESTORAN.NEXTVAL INTO :NEW.RESTORAN_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_RESTORAN_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARIS_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARIS_ID" 
BEFORE INSERT ON SIPARIS
FOR EACH ROW
BEGIN
    IF :NEW.SIPARIS_ID IS NULL THEN
        SELECT SEQ_SIPARIS.NEXTVAL INTO :NEW.SIPARIS_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_SIPARIS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARIS_LOG
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARIS_LOG" 
AFTER INSERT ON SIPARIS
FOR EACH ROW
BEGIN
    INSERT INTO LOGTABLO (ACIKLAMA)
    VALUES ('Yeni siparis eklendi. Siparis ID: ' || :NEW.SIPARIS_ID);
END;

/
ALTER TRIGGER "TRG_SIPARIS_LOG" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_SIPARISDETAY_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_SIPARISDETAY_ID" 
BEFORE INSERT ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.SIPARISDETAY_ID IS NULL THEN
        SELECT SEQ_SIPARISDETAY.NEXTVAL INTO :NEW.SIPARISDETAY_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_SIPARISDETAY_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_ADET_KONTROL
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_ADET_KONTROL" 
BEFORE INSERT OR UPDATE ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.ADET <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Adet 0 veya daha kucuk olamaz.');
    END IF;
END;

/
ALTER TRIGGER "TRG_DETAY_ADET_KONTROL" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_FIYAT_KOMISYON
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_FIYAT_KOMISYON" 
BEFORE INSERT OR UPDATE OF URUN_ID, ADET ON SIPARISDETAY
FOR EACH ROW
DECLARE
    v_birim_fiyat URUN.FIYAT%TYPE;
    v_komisyon_orani RESTORAN.KOMISYON_ORANI%TYPE;
BEGIN
    SELECT u.FIYAT, r.KOMISYON_ORANI
    INTO v_birim_fiyat, v_komisyon_orani
    FROM URUN u
    JOIN RESTORAN r ON r.RESTORAN_ID = u.RESTORAN_ID
    WHERE u.URUN_ID = :NEW.URUN_ID;

    :NEW.FIYAT := v_birim_fiyat * :NEW.ADET;
    :NEW.KOMISYON := :NEW.FIYAT * v_komisyon_orani;
END;

/
ALTER TRIGGER "TRG_DETAY_FIYAT_KOMISYON" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DETAY_DURUM_TARIH
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_DETAY_DURUM_TARIH" 
BEFORE INSERT OR UPDATE OF DURUM ON SIPARISDETAY
FOR EACH ROW
BEGIN
    IF :NEW.DURUM IS NULL THEN
        :NEW.DURUM := 'HAZIRLANIYOR';
    END IF;
    :NEW.GUNCELLEME_TARIHI := SYSDATE;
END;

/
ALTER TRIGGER "TRG_DETAY_DURUM_TARIH" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_URUN_ID
--------------------------------------------------------

  CREATE OR REPLACE TRIGGER "TRG_URUN_ID" 
BEFORE INSERT ON URUN
FOR EACH ROW
BEGIN
    IF :NEW.URUN_ID IS NULL THEN
        SELECT SEQ_URUN.NEXTVAL INTO :NEW.URUN_ID FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "TRG_URUN_ID" ENABLE;
--------------------------------------------------------
--  DDL for Procedure MUSTERI_EKLE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "MUSTERI_EKLE" (
    p_isim    IN VARCHAR2,
    p_email   IN VARCHAR2,
    p_telefon IN VARCHAR2,
    p_adres   IN VARCHAR2
) IS
BEGIN
    INSERT INTO MUSTERI (ISIM, EMAIL, TELEFON, ADRES)
    VALUES (p_isim, p_email, p_telefon, p_adres);
END;

/
--------------------------------------------------------
--  DDL for Procedure ODEME_AL
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "ODEME_AL" (
    p_siparis_id IN NUMBER,
    p_odeme_yontemi IN VARCHAR2,
    p_kart_son4 IN VARCHAR2 DEFAULT NULL
) IS
    v_tutar NUMBER(10,2);
BEGIN
    SELECT TOPLAM_TUTAR
    INTO v_tutar
    FROM SIPARIS
    WHERE SIPARIS_ID = p_siparis_id;

    INSERT INTO ODEME (SIPARIS_ID, ODENEN_TUTAR, ODEME_YONTEMI, KART_SON4)
    VALUES (p_siparis_id, v_tutar, p_odeme_yontemi, p_kart_son4);
END;

/
--------------------------------------------------------
--  DDL for Procedure RESTORAN_EKLE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "RESTORAN_EKLE" (
    p_isim    IN VARCHAR2,
    p_adres   IN VARCHAR2,
    p_telefon IN VARCHAR2,
    p_durum   IN VARCHAR2 DEFAULT 'ACIK'
) IS
BEGIN
    INSERT INTO RESTORAN (ISIM, ADRES, TELEFON, DURUM)
    VALUES (p_isim, p_adres, p_telefon, p_durum);
END;

/
--------------------------------------------------------
--  DDL for Procedure RESTORAN_URUN_LISTELE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "RESTORAN_URUN_LISTELE" (
    p_restoran_id IN NUMBER,
    p_sonuc OUT SYS_REFCURSOR
) IS
BEGIN
    OPEN p_sonuc FOR
        SELECT r.ISIM AS RESTORAN_ADI,
               k.KATEGORI_ADI,
               u.AD AS URUN_ADI,
               u.FIYAT,
               CASE u.AKTIF WHEN 1 THEN 'AKTIF' ELSE 'PASIF' END AS URUN_DURUMU
        FROM RESTORAN r
        JOIN URUN u ON u.RESTORAN_ID = r.RESTORAN_ID
        LEFT JOIN KATEGORI k ON k.KATEGORI_ID = u.KATEGORI_ID
        WHERE r.RESTORAN_ID = p_restoran_id
        ORDER BY k.KATEGORI_ADI, u.AD;
END;

/
--------------------------------------------------------
--  DDL for Procedure SIPARIS_EKLE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "SIPARIS_EKLE" (
    p_musteri_id  IN NUMBER,
    p_restoran_id IN NUMBER,
    p_urunler     IN SYS.ODCINUMBERLIST,
    p_adetler     IN SYS.ODCINUMBERLIST,
    p_kupon_kodu  IN VARCHAR2 DEFAULT NULL,
    p_siparis_id  OUT NUMBER
) IS
    v_toplam NUMBER(10,2) := 0;
    v_indirim NUMBER(5,2) := 0;
    v_urun_restoran NUMBER;
BEGIN
    IF p_urunler.COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'En az bir urun secilmelidir.');
    END IF;

    IF p_urunler.COUNT != p_adetler.COUNT THEN
        RAISE_APPLICATION_ERROR(-20011, 'Urun ve adet sayisi esit olmalidir.');
    END IF;

    IF p_kupon_kodu IS NOT NULL THEN
        SELECT INDIRIM_ORANI
        INTO v_indirim
        FROM KUPON
        WHERE KUPON_KODU = p_kupon_kodu
          AND AKTIF = 1
          AND SON_KULLANMA >= TRUNC(SYSDATE);
    END IF;

    INSERT INTO SIPARIS (MUSTERI_ID, RESTORAN_ID, KUPON_KODU, TOPLAM_TUTAR, SIPARIS_DURUMU)
    VALUES (p_musteri_id, p_restoran_id, p_kupon_kodu, 0, 'OLUSTURULDU')
    RETURNING SIPARIS_ID INTO p_siparis_id;

    FOR i IN 1 .. p_urunler.COUNT LOOP
        SELECT RESTORAN_ID
        INTO v_urun_restoran
        FROM URUN
        WHERE URUN_ID = p_urunler(i);

        IF v_urun_restoran != p_restoran_id THEN
            RAISE_APPLICATION_ERROR(-20012, 'Siparisteki tum urunler ayni restorana ait olmalidir.');
        END IF;

        INSERT INTO SIPARISDETAY (SIPARIS_ID, URUN_ID, ADET)
        VALUES (p_siparis_id, p_urunler(i), p_adetler(i));
    END LOOP;

    SELECT NVL(SUM(FIYAT), 0)
    INTO v_toplam
    FROM SIPARISDETAY
    WHERE SIPARIS_ID = p_siparis_id;

    v_toplam := v_toplam - (v_toplam * v_indirim);

    UPDATE SIPARIS
    SET TOPLAM_TUTAR = v_toplam,
        SIPARIS_DURUMU = 'HAZIRLANIYOR'
    WHERE SIPARIS_ID = p_siparis_id;
END;

/
--------------------------------------------------------
--  DDL for Procedure URUN_EKLE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE PROCEDURE "URUN_EKLE" (
    p_restoran_id IN NUMBER,
    p_kategori_id IN NUMBER,
    p_ad          IN VARCHAR2,
    p_fiyat       IN NUMBER
) IS
BEGIN
    INSERT INTO URUN (RESTORAN_ID, KATEGORI_ID, AD, FIYAT)
    VALUES (p_restoran_id, p_kategori_id, p_ad, p_fiyat);
END;

/
--------------------------------------------------------
--  DDL for Function GUNLUK_CIRO
--------------------------------------------------------

  CREATE OR REPLACE FUNCTION "GUNLUK_CIRO" (
    p_tarih IN DATE
) RETURN NUMBER IS
    v_ciro NUMBER;
BEGIN
    SELECT NVL(SUM(TOPLAM_TUTAR), 0)
    INTO v_ciro
    FROM SIPARIS
    WHERE TRUNC(SIPARIS_TARIHI) = TRUNC(p_tarih);

    RETURN v_ciro;
END;

/
--------------------------------------------------------
--  DDL for Function MUSTERI_SIPARIS_SAYISI
--------------------------------------------------------

  CREATE OR REPLACE FUNCTION "MUSTERI_SIPARIS_SAYISI" (
    p_musteri_id IN NUMBER
) RETURN NUMBER IS
    v_sayi NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_sayi
    FROM SIPARIS
    WHERE MUSTERI_ID = p_musteri_id;

    RETURN v_sayi;
END;

/
--------------------------------------------------------
--  DDL for Function RESTORAN_ORTALAMA_PUAN
--------------------------------------------------------

  CREATE OR REPLACE FUNCTION "RESTORAN_ORTALAMA_PUAN" (
    p_restoran_id IN NUMBER
) RETURN NUMBER IS
    v_ortalama NUMBER;
BEGIN
    SELECT NVL(ROUND(AVG(sd.PUAN), 2), 0)
    INTO v_ortalama
    FROM SIPARISDETAY sd
    JOIN URUN u ON u.URUN_ID = sd.URUN_ID
    WHERE u.RESTORAN_ID = p_restoran_id
      AND sd.PUAN IS NOT NULL;

    RETURN v_ortalama;
END;

/
--------------------------------------------------------
--  DDL for Function RESTORAN_TOPLAM_KOMISYON
--------------------------------------------------------

  CREATE OR REPLACE FUNCTION "RESTORAN_TOPLAM_KOMISYON" (
    p_restoran_id IN NUMBER
) RETURN NUMBER IS
    v_toplam NUMBER;
BEGIN
    SELECT NVL(SUM(sd.KOMISYON), 0)
    INTO v_toplam
    FROM SIPARISDETAY sd
    JOIN URUN u ON u.URUN_ID = sd.URUN_ID
    WHERE u.RESTORAN_ID = p_restoran_id;

    RETURN v_toplam;
END;

/
--------------------------------------------------------
--  DDL for Function RESTORAN_TOPLAM_SATIS
--------------------------------------------------------

  CREATE OR REPLACE FUNCTION "RESTORAN_TOPLAM_SATIS" (
    p_restoran_id IN NUMBER
) RETURN NUMBER IS
    v_toplam NUMBER;
BEGIN
    SELECT NVL(SUM(sd.FIYAT), 0)
    INTO v_toplam
    FROM SIPARISDETAY sd
    JOIN URUN u ON u.URUN_ID = sd.URUN_ID
    WHERE u.RESTORAN_ID = p_restoran_id;

    RETURN v_toplam;
END;

/
--------------------------------------------------------
--  Constraints for Table KATEGORI
--------------------------------------------------------

  ALTER TABLE "KATEGORI" ADD CONSTRAINT "UQ_KATEGORI_ADI" UNIQUE ("KATEGORI_ADI") ENABLE;
  ALTER TABLE "KATEGORI" ADD CONSTRAINT "PK_KATEGORI" PRIMARY KEY ("KATEGORI_ID") ENABLE;
  ALTER TABLE "KATEGORI" MODIFY ("KATEGORI_ADI" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table KUPON
--------------------------------------------------------

  ALTER TABLE "KUPON" ADD CONSTRAINT "PK_KUPON" PRIMARY KEY ("KUPON_KODU") ENABLE;
  ALTER TABLE "KUPON" ADD CONSTRAINT "CHK_KUPON_AKTIF" CHECK (AKTIF IN (0,1)) ENABLE;
  ALTER TABLE "KUPON" ADD CONSTRAINT "CHK_KUPON_INDIRIM" CHECK (INDIRIM_ORANI BETWEEN 0 AND 1) ENABLE;
  ALTER TABLE "KUPON" MODIFY ("AKTIF" NOT NULL ENABLE);
  ALTER TABLE "KUPON" MODIFY ("SON_KULLANMA" NOT NULL ENABLE);
  ALTER TABLE "KUPON" MODIFY ("INDIRIM_ORANI" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table LOGTABLO
--------------------------------------------------------

  ALTER TABLE "LOGTABLO" ADD CONSTRAINT "PK_LOGTABLO" PRIMARY KEY ("LOG_ID") ENABLE;
  ALTER TABLE "LOGTABLO" MODIFY ("LOG_TARIH" NOT NULL ENABLE);
  ALTER TABLE "LOGTABLO" MODIFY ("ACIKLAMA" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table MUSTERI
--------------------------------------------------------

  ALTER TABLE "MUSTERI" ADD CONSTRAINT "UQ_MUSTERI_EMAIL" UNIQUE ("EMAIL") ENABLE;
  ALTER TABLE "MUSTERI" ADD CONSTRAINT "PK_MUSTERI" PRIMARY KEY ("MUSTERI_ID") ENABLE;
  ALTER TABLE "MUSTERI" ADD CONSTRAINT "CHK_MUSTERI_TELEFON" CHECK (REGEXP_LIKE(TELEFON, '^[0-9]{10,11}$')) ENABLE;
  ALTER TABLE "MUSTERI" ADD CONSTRAINT "CHK_MUSTERI_EMAIL" CHECK (INSTR(EMAIL, '@') > 1) ENABLE;
  ALTER TABLE "MUSTERI" MODIFY ("ADRES" NOT NULL ENABLE);
  ALTER TABLE "MUSTERI" MODIFY ("TELEFON" NOT NULL ENABLE);
  ALTER TABLE "MUSTERI" MODIFY ("EMAIL" NOT NULL ENABLE);
  ALTER TABLE "MUSTERI" MODIFY ("ISIM" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table ODEME
--------------------------------------------------------

  ALTER TABLE "ODEME" ADD CONSTRAINT "PK_ODEME" PRIMARY KEY ("ODEME_ID") ENABLE;
  ALTER TABLE "ODEME" ADD CONSTRAINT "CHK_KART_SON4" CHECK (KART_SON4 IS NULL OR REGEXP_LIKE(KART_SON4, '^[0-9]{4}$')) ENABLE;
  ALTER TABLE "ODEME" ADD CONSTRAINT "CHK_ODEME_YONTEM" CHECK (ODEME_YONTEMI IN ('KART','NAKIT','ONLINE')) ENABLE;
  ALTER TABLE "ODEME" ADD CONSTRAINT "CHK_ODEME_TUTAR" CHECK (ODENEN_TUTAR >= 0) ENABLE;
  ALTER TABLE "ODEME" MODIFY ("ODEME_YONTEMI" NOT NULL ENABLE);
  ALTER TABLE "ODEME" MODIFY ("ODENEN_TUTAR" NOT NULL ENABLE);
  ALTER TABLE "ODEME" MODIFY ("ODEME_TARIHI" NOT NULL ENABLE);
  ALTER TABLE "ODEME" MODIFY ("SIPARIS_ID" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table RESTORAN
--------------------------------------------------------

  ALTER TABLE "RESTORAN" ADD CONSTRAINT "UQ_RESTORAN_ISIM_ADRES" UNIQUE ("ISIM", "ADRES") ENABLE;
  ALTER TABLE "RESTORAN" ADD CONSTRAINT "PK_RESTORAN" PRIMARY KEY ("RESTORAN_ID") ENABLE;
  ALTER TABLE "RESTORAN" ADD CONSTRAINT "CHK_RESTORAN_KOMISYON" CHECK (KOMISYON_ORANI BETWEEN 0 AND 1) ENABLE;
  ALTER TABLE "RESTORAN" ADD CONSTRAINT "CHK_RESTORAN_DURUM" CHECK (DURUM IN ('ACIK','KAPALI')) ENABLE;
  ALTER TABLE "RESTORAN" MODIFY ("KOMISYON_ORANI" NOT NULL ENABLE);
  ALTER TABLE "RESTORAN" MODIFY ("DURUM" NOT NULL ENABLE);
  ALTER TABLE "RESTORAN" MODIFY ("TELEFON" NOT NULL ENABLE);
  ALTER TABLE "RESTORAN" MODIFY ("ADRES" NOT NULL ENABLE);
  ALTER TABLE "RESTORAN" MODIFY ("ISIM" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table SIPARIS
--------------------------------------------------------

  ALTER TABLE "SIPARIS" ADD CONSTRAINT "PK_SIPARIS" PRIMARY KEY ("SIPARIS_ID") ENABLE;
  ALTER TABLE "SIPARIS" ADD CONSTRAINT "CHK_SIPARIS_DURUM" CHECK (SIPARIS_DURUMU IN ('OLUSTURULDU','HAZIRLANIYOR','YOLDA','TESLIM_EDILDI','IPTAL')) ENABLE;
  ALTER TABLE "SIPARIS" ADD CONSTRAINT "CHK_SIPARIS_TOPLAM" CHECK (TOPLAM_TUTAR >= 0) ENABLE;
  ALTER TABLE "SIPARIS" MODIFY ("SIPARIS_DURUMU" NOT NULL ENABLE);
  ALTER TABLE "SIPARIS" MODIFY ("TOPLAM_TUTAR" NOT NULL ENABLE);
  ALTER TABLE "SIPARIS" MODIFY ("SIPARIS_TARIHI" NOT NULL ENABLE);
  ALTER TABLE "SIPARIS" MODIFY ("RESTORAN_ID" NOT NULL ENABLE);
  ALTER TABLE "SIPARIS" MODIFY ("MUSTERI_ID" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table SIPARISDETAY
--------------------------------------------------------

  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "PK_SIPARISDETAY" PRIMARY KEY ("SIPARISDETAY_ID") ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "CHK_DETAY_DURUM" CHECK (DURUM IN ('HAZIRLANIYOR','YOLDA','TESLIM_EDILDI','IPTAL')) ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "CHK_DETAY_PUAN" CHECK (PUAN IS NULL OR PUAN BETWEEN 1 AND 5) ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "CHK_DETAY_KOMISYON" CHECK (KOMISYON >= 0) ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "CHK_DETAY_FIYAT" CHECK (FIYAT >= 0) ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "CHK_DETAY_ADET" CHECK (ADET > 0) ENABLE;
  ALTER TABLE "SIPARISDETAY" MODIFY ("DURUM" NOT NULL ENABLE);
  ALTER TABLE "SIPARISDETAY" MODIFY ("KOMISYON" NOT NULL ENABLE);
  ALTER TABLE "SIPARISDETAY" MODIFY ("FIYAT" NOT NULL ENABLE);
  ALTER TABLE "SIPARISDETAY" MODIFY ("ADET" NOT NULL ENABLE);
  ALTER TABLE "SIPARISDETAY" MODIFY ("URUN_ID" NOT NULL ENABLE);
  ALTER TABLE "SIPARISDETAY" MODIFY ("SIPARIS_ID" NOT NULL ENABLE);
--------------------------------------------------------
--  Constraints for Table URUN
--------------------------------------------------------

  ALTER TABLE "URUN" ADD CONSTRAINT "UQ_URUN_RESTORAN_AD" UNIQUE ("RESTORAN_ID", "AD") ENABLE;
  ALTER TABLE "URUN" ADD CONSTRAINT "PK_URUN" PRIMARY KEY ("URUN_ID") ENABLE;
  ALTER TABLE "URUN" ADD CONSTRAINT "CHK_URUN_AKTIF" CHECK (AKTIF IN (0,1)) ENABLE;
  ALTER TABLE "URUN" ADD CONSTRAINT "CHK_URUN_FIYAT" CHECK (FIYAT > 0) ENABLE;
  ALTER TABLE "URUN" MODIFY ("AKTIF" NOT NULL ENABLE);
  ALTER TABLE "URUN" MODIFY ("FIYAT" NOT NULL ENABLE);
  ALTER TABLE "URUN" MODIFY ("AD" NOT NULL ENABLE);
  ALTER TABLE "URUN" MODIFY ("RESTORAN_ID" NOT NULL ENABLE);
--------------------------------------------------------
--  Ref Constraints for Table ODEME
--------------------------------------------------------

  ALTER TABLE "ODEME" ADD CONSTRAINT "FK_ODEME_SIPARIS" FOREIGN KEY ("SIPARIS_ID")
	  REFERENCES "SIPARIS" ("SIPARIS_ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table SIPARIS
--------------------------------------------------------

  ALTER TABLE "SIPARIS" ADD CONSTRAINT "FK_SIPARIS_KUPON" FOREIGN KEY ("KUPON_KODU")
	  REFERENCES "KUPON" ("KUPON_KODU") ENABLE;
  ALTER TABLE "SIPARIS" ADD CONSTRAINT "FK_SIPARIS_MUSTERI" FOREIGN KEY ("MUSTERI_ID")
	  REFERENCES "MUSTERI" ("MUSTERI_ID") ENABLE;
  ALTER TABLE "SIPARIS" ADD CONSTRAINT "FK_SIPARIS_RESTORAN" FOREIGN KEY ("RESTORAN_ID")
	  REFERENCES "RESTORAN" ("RESTORAN_ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table SIPARISDETAY
--------------------------------------------------------

  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "FK_DETAY_SIPARIS" FOREIGN KEY ("SIPARIS_ID")
	  REFERENCES "SIPARIS" ("SIPARIS_ID") ENABLE;
  ALTER TABLE "SIPARISDETAY" ADD CONSTRAINT "FK_DETAY_URUN" FOREIGN KEY ("URUN_ID")
	  REFERENCES "URUN" ("URUN_ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table URUN
--------------------------------------------------------

  ALTER TABLE "URUN" ADD CONSTRAINT "FK_URUN_KATEGORI" FOREIGN KEY ("KATEGORI_ID")
	  REFERENCES "KATEGORI" ("KATEGORI_ID") ENABLE;
  ALTER TABLE "URUN" ADD CONSTRAINT "FK_URUN_RESTORAN" FOREIGN KEY ("RESTORAN_ID")
	  REFERENCES "RESTORAN" ("RESTORAN_ID") ENABLE;
