CREATE TABLE Beszallito (
    ID NUMBER(4) PRIMARY KEY,
    Nev VARCHAR2(50) NOT NULL,
    Varos VARCHAR2(30),
    Telefon VARCHAR2(20),
    Szallitasi_dij NUMBER(8),
    Szerzodes_datuma DATE
);

DESC Beszallito;

CREATE TABLE Termek (
    ID NUMBER(4) PRIMARY KEY,
    Nev VARCHAR2(50) NOT NULL,
    Kategoria VARCHAR2(30),
    Ar NUMBER(8) NOT NULL,
    Keszlet NUMBER(5),
    Lejarati_datum DATE,
    Beszallito_ID NUMBER(4) NOT NULL,

    FOREIGN KEY (Beszallito_ID)
    REFERENCES Beszallito(ID)
);

DESC Termek;


INSERT INTO Beszallito VALUES
(1, 'Szabolcs Tej Kft.', 'Nyiregyhaza', '06301111111',
3500, TO_DATE('2023.03.12','YYYY.MM.DD'));

INSERT INTO Beszallito VALUES
(2, 'Tisza Pekseg Kft.', 'Tiszalok', '06302222222',
1500, TO_DATE('2022.05.20','YYYY.MM.DD'));

INSERT INTO Beszallito VALUES
(3, 'Hajdu Hus Kft.', 'Debrecen', '06303333333',
4500, TO_DATE('2024.01.15','YYYY.MM.DD'));

INSERT INTO Beszallito VALUES
(4, 'Friss Ital Kft.', 'Tokaj', '06304444444',
2800, TO_DATE('2023.08.10','YYYY.MM.DD'));

INSERT INTO Beszallito VALUES
(5, 'Edes Elet Kft.', 'Szerencs', '06305555555',
3200, TO_DATE('2025.02.18','YYYY.MM.DD'));

COMMIT;

SELECT * FROM Beszallito;


INSERT INTO Termek VALUES
(1, 'Tej 2.8%', 'Tejtermek', 399, 45,
TO_DATE('2027.01.15','YYYY.MM.DD'), 1);

INSERT INTO Termek VALUES
(2, 'Tejfol', 'Tejtermek', 549, 8,
TO_DATE('2027.01.10','YYYY.MM.DD'), 1);

INSERT INTO Termek VALUES
(3, 'Turo', 'Tejtermek', 699, 12,
TO_DATE('2027.01.08','YYYY.MM.DD'), 1);



INSERT INTO Termek VALUES
(4, 'Feher kenyer', 'Pekaru', 799, 25,
TO_DATE('2026.12.20','YYYY.MM.DD'), 2);

INSERT INTO Termek VALUES
(5, 'Kifli', 'Pekaru', 99, 60,
TO_DATE('2026.12.19','YYYY.MM.DD'), 2);

INSERT INTO Termek VALUES
(6, 'Zsemle', 'Pekaru', 89, 5,
TO_DATE('2026.12.19','YYYY.MM.DD'), 2);



INSERT INTO Termek VALUES
(7, 'Parizsi', 'Hustermek', 899, 15,
TO_DATE('2027.01.12','YYYY.MM.DD'), 3);

INSERT INTO Termek VALUES
(8, 'Szalami', 'Hustermek', 1499, 7,
TO_DATE('2027.03.15','YYYY.MM.DD'), 3);

INSERT INTO Termek VALUES
(9, 'Virsli', 'Hustermek', 1199, 20,
TO_DATE('2027.01.20','YYYY.MM.DD'), 3);


INSERT INTO Termek VALUES
(10, 'Coca Cola', 'Ital', 649, 35,
TO_DATE('2027.08.15','YYYY.MM.DD'), 4);

INSERT INTO Termek VALUES
(11, 'Asvanyviz', 'Ital', 199, 100,
TO_DATE('2027.10.10','YYYY.MM.DD'), 4);

INSERT INTO Termek VALUES
(12, 'Narancsle', 'Ital', 799, 9,
TO_DATE('2027.06.20','YYYY.MM.DD'), 4);


INSERT INTO Termek VALUES
(13, 'Tejcsokolade', 'Edesseg', 599, 30,
TO_DATE('2027.07.15','YYYY.MM.DD'), 5);

INSERT INTO Termek VALUES
(14, 'Ostya', 'Edesseg', 349, 6,
TO_DATE('2027.05.10','YYYY.MM.DD'), 5);

INSERT INTO Termek VALUES
(15, 'Haztartasi keksz', 'Edesseg', 499, 40,
TO_DATE('2027.09.18','YYYY.MM.DD'), 5);


SELECT * FROM Termek;

SELECT Termek.ID, Termek.Nev, Termek.Ar,
       Beszallito.Nev AS Beszallito_neve
FROM Termek
INNER JOIN Beszallito
ON Termek.Beszallito_ID = Beszallito.ID
ORDER BY Termek.ID;




CREATE OR REPLACE PROCEDURE UjTermek (
    idbe IN NUMBER,
    nevbe IN VARCHAR2,
    kategoriabe IN VARCHAR2,
    arbe IN NUMBER,
    keszletbe IN NUMBER,
    lejaratbe IN DATE,
    beszallitobe IN NUMBER
) IS

BEGIN

    INSERT INTO Termek VALUES
    (idbe, nevbe, kategoriabe, arbe,
     keszletbe, lejaratbe, beszallitobe);

END;
/



BEGIN

    UjTermek(16, 'Gyumolcsjoghurt', 'Tejtermek',
             349, 25,
             TO_DATE('2027.01.25','YYYY.MM.DD'), 1);

END;
/

COMMIT;


SELECT * FROM Termek WHERE ID = 16;


SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE TermekModosit
(idbe IN NUMBER, arbe IN NUMBER) IS

BEGIN

    UPDATE Termek
    SET Ar = arbe
    WHERE ID = idbe;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nincs ilyen azonositoju termek!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('A termek aranak modositasa sikeres!');
    END IF;

END;
/



BEGIN
    TermekModosit(16, 399);
END;
/

COMMIT;


SELECT * FROM Termek WHERE ID = 16;

BEGIN
    TermekModosit(99, 1500);
END;
/


CREATE OR REPLACE PROCEDURE TermekTorles
(idbe IN NUMBER) IS

BEGIN

    DELETE FROM Termek
    WHERE ID = idbe;

    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE('A termek torlese sikeres!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('A termek nem talalhato!');
    END IF;

END;
/

-- Torles tesztelese

BEGIN
    TermekTorles(16);
END;
/

COMMIT;


SELECT * FROM Termek WHERE ID = 16;


SELECT COUNT(*) AS Termekek_szama
FROM Termek;


CREATE OR REPLACE FUNCTION TermekAdatok
(idbe IN NUMBER) RETURN VARCHAR2 AS

    tnev Termek.Nev%TYPE;
    tar Termek.Ar%TYPE;
    tkeszlet Termek.Keszlet%TYPE;

BEGIN

    SELECT Nev, Ar, Keszlet
    INTO tnev, tar, tkeszlet
    FROM Termek
    WHERE ID = idbe;

    RETURN tnev || ', Ara: ' || tar ||
           ' Ft, Keszlet: ' || tkeszlet || ' db';

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 'Nincs ilyen azonositoju termek!';

END;
/

SELECT TermekAdatok(1) AS Termek_adatai
FROM dual;

SELECT TermekAdatok(99) AS Termek_adatai
FROM dual;


CREATE OR REPLACE FUNCTION KategoriaAtlagAr
(kategoriabe IN VARCHAR2) RETURN NUMBER AS

    atlag NUMBER;

BEGIN

    SELECT AVG(Ar)
    INTO atlag
    FROM Termek
    WHERE Kategoria = kategoriabe;

    RETURN ROUND(atlag, 2);

END;
/


SELECT KategoriaAtlagAr('Tejtermek') AS Atlagar
FROM dual;


SELECT DISTINCT Kategoria,
       KategoriaAtlagAr(Kategoria) AS Atlagar
FROM Termek
ORDER BY Kategoria;


SELECT Nev, Keszlet
FROM Termek
WHERE Keszlet < 10
ORDER BY ID;



SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE AlacsonyKeszlet
(hatar IN NUMBER) IS

    CURSOR termek_kurzor IS
        SELECT Nev, Keszlet
        FROM Termek
        WHERE Keszlet < hatar
        ORDER BY ID;

    tnev Termek.Nev%TYPE;
    tkeszlet Termek.Keszlet%TYPE;

BEGIN

    OPEN termek_kurzor;

    LOOP

        FETCH termek_kurzor INTO tnev, tkeszlet;

        EXIT WHEN termek_kurzor%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            tnev || ' - Keszlet: ' || tkeszlet || ' db'
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Osszesen: ' || termek_kurzor%ROWCOUNT || ' termek'
    );

    CLOSE termek_kurzor;

END;
/

BEGIN
    AlacsonyKeszlet(10);
END;
/

BEGIN
    AlacsonyKeszlet(7);
END;
/


CREATE TABLE Naplo (
    ID NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Muvelet VARCHAR2(10),
    Termek_ID NUMBER(4),
    Termek_nev VARCHAR2(50),
    Regi_ar NUMBER(8),
    Uj_ar NUMBER(8),
    Datum DATE,
    Felhasznalo VARCHAR2(128)
);

DESC Naplo;


CREATE OR REPLACE TRIGGER TermekNaplo
AFTER INSERT OR UPDATE OR DELETE ON Termek
FOR EACH ROW

BEGIN

    IF INSERTING THEN

        INSERT INTO Naplo
        (Muvelet, Termek_ID, Termek_nev,
         Regi_ar, Uj_ar, Datum, Felhasznalo)

        VALUES
        ('INSERT', :NEW.ID, :NEW.Nev,
         NULL, :NEW.Ar, SYSDATE, USER);

    ELSIF UPDATING THEN

        INSERT INTO Naplo
        (Muvelet, Termek_ID, Termek_nev,
         Regi_ar, Uj_ar, Datum, Felhasznalo)

        VALUES
        ('UPDATE', :NEW.ID, :NEW.Nev,
         :OLD.Ar, :NEW.Ar, SYSDATE, USER);

    ELSIF DELETING THEN

        INSERT INTO Naplo
        (Muvelet, Termek_ID, Termek_nev,
         Regi_ar, Uj_ar, Datum, Felhasznalo)

        VALUES
        ('DELETE', :OLD.ID, :OLD.Nev,
         :OLD.Ar, NULL, SYSDATE, USER);

    END IF;

END;
/



BEGIN
    UjTermek(16, 'Gyumolcsjoghurt', 'Tejtermek',
             349, 25,
             TO_DATE('2027.01.25','YYYY.MM.DD'), 1);
END;
/

COMMIT;

SELECT * FROM Naplo;

BEGIN
    TermekModosit(16, 399);
END;
/

COMMIT;

BEGIN
    TermekTorles(16);
END;
/

COMMIT;


SELECT ID, Muvelet, Termek_ID, Termek_nev,
       Regi_ar, Uj_ar,
       TO_CHAR(Datum, 'YYYY.MM.DD HH24:MI:SS') AS Idopont,
       Felhasznalo
FROM Naplo
ORDER BY ID;



CREATE OR REPLACE PACKAGE TermekCsomag AS

    FUNCTION TermekAdatok
    (idbe IN NUMBER) RETURN VARCHAR2;

    FUNCTION KategoriaAtlagAr
    (kategoriabe IN VARCHAR2) RETURN NUMBER;

    PROCEDURE AlacsonyKeszlet
    (hatar IN NUMBER);

END TermekCsomag;
/


CREATE OR REPLACE PACKAGE BODY TermekCsomag AS

       FUNCTION TermekAdatok
    (idbe IN NUMBER) RETURN VARCHAR2 AS

        tnev Termek.Nev%TYPE;
        tar Termek.Ar%TYPE;
        tkeszlet Termek.Keszlet%TYPE;

    BEGIN

        SELECT Nev, Ar, Keszlet
        INTO tnev, tar, tkeszlet
        FROM Termek
        WHERE ID = idbe;

        RETURN tnev || ', Ara: ' || tar ||
               ' Ft, Keszlet: ' || tkeszlet || ' db';

    EXCEPTION

        WHEN NO_DATA_FOUND THEN
            RETURN 'Nincs ilyen azonositoju termek!';

    END TermekAdatok;


    FUNCTION KategoriaAtlagAr
    (kategoriabe IN VARCHAR2) RETURN NUMBER AS

        atlag NUMBER;

    BEGIN

        SELECT AVG(Ar)
        INTO atlag
        FROM Termek
        WHERE Kategoria = kategoriabe;

        RETURN ROUND(atlag, 2);

    END KategoriaAtlagAr;


    PROCEDURE AlacsonyKeszlet
    (hatar IN NUMBER) IS

        CURSOR termek_kurzor IS
            SELECT Nev, Keszlet
            FROM Termek
            WHERE Keszlet < hatar
            ORDER BY ID;

        tnev Termek.Nev%TYPE;
        tkeszlet Termek.Keszlet%TYPE;

    BEGIN

        OPEN termek_kurzor;

        LOOP

            FETCH termek_kurzor INTO tnev, tkeszlet;

            EXIT WHEN termek_kurzor%NOTFOUND;

            DBMS_OUTPUT.PUT_LINE(
                tnev || ' - Keszlet: ' ||
                tkeszlet || ' db'
            );

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            'Osszesen: ' ||
            termek_kurzor%ROWCOUNT || ' termek'
        );

        CLOSE termek_kurzor;

    END AlacsonyKeszlet;

END TermekCsomag;
/


SELECT TermekAdatok(1) FROM dual;


SELECT TermekCsomag.TermekAdatok(1)
AS Termek_adatai
FROM dual;


SELECT TermekCsomag.KategoriaAtlagAr('Tejtermek')
AS Atlagar
FROM dual;

SELECT TermekCsomag.TermekAdatok(1) AS Termek_adatai,
       TermekCsomag.KategoriaAtlagAr('Tejtermek') AS Atlagar
FROM dual;


SET SERVEROUTPUT ON

BEGIN
    TermekCsomag.AlacsonyKeszlet(10);
END;
/


SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE IN
('TABLE', 'PROCEDURE', 'FUNCTION',
 'TRIGGER', 'PACKAGE', 'PACKAGE BODY')
AND OBJECT_NAME NOT LIKE 'BIN$%'
ORDER BY OBJECT_TYPE, OBJECT_NAME;
