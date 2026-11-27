CREATE or REPLACE PROCEDURE UjAuto ( idbe in number,rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char) is
 BEGIN
    INSERT INTO Auto2 VALUES (idbe, rszbe, tipbe, szinbe, korbe, arbe, muszbe);
END;

CREATE OR REPLACE PROCEDURE AutoModosit (idbe in number, szinbe in char) is
BEGIN
    UPDATE Auto2 SET Szin = szinbe WHERE ID = idbe;
END;

Select * from auto2;

CREATE OR REPLACE PROCEDURE AutoTorol (idbe in number) is
BEGIN
        DELETE FROM Auto2 WHERE ID = idbe;
END;

CREATE OR REPLACE PACKAGE AutoCsomag as
    PROCEDURE UjAuto ( idbe in number, rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char);
    PROCEDURE AutoModosit(idbe in number, szinbe in char);
    PROCEDURE AutoTorol (idbe in number);
END AutoCsomag;

CREATE OR REPLACE PACKAGE body AutoCsomag as
 PROCEDURE UjAuto ( idbe in number, rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char) is
 BEGIN 
 INSERT INTO Auto2 VALUES (idbe, rszbe, tipbe,szinbe,korbe,arbe, muszbe);
 END;
PROCEDURE AutoModosit(idbe in number, szinbe in char) is
BEGIN
UPDATE Auto2 set szin= szinbe  where id=idbe;
end;
PROCEDURE AutoTorol (idbe in number) is
BEGIN
DELETE from Auto2 where id = idbe;
END;
END AutoCsomag;

BEGIN
    AutoCsomag.Automodosit(14,'Ezust');
END;


