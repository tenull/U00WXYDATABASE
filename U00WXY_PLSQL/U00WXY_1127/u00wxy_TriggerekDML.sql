select * from auto2;

CREATE TABLE AutoNaplo(
    Datum timestamp,
    Esemeny varchar2(30),
    Adat varchar(150)
);

describe AutoNaplo;

Select * from autonaplo;

CREATE OR REPLACE TRIGGER TriggerAutoInsert AFTER INSERT ON Auto2 FOR EACH ROW
BEGIN
    INSERT INTO AutoNaplo VALUES(sysdate, 'Beszúrás', :new.ID||'_'
     ||:new.Rendszam||'_'||:new.Tipus||'_'||:new.Szin||'_'||:new.Kor||'_'||:new.Ar||'_'||:new:Muszaki_erv);
END;


CREATE OR REPLACE TRIGGER TriggerAutoMidified AFTER UPDATE ON Auto2 FOR EACH ROW
BEGIN
    INSERT INTO AutoNaplo VALUES(sysdate, 'Módosítás', :new.ID||'_'
     ||:new.Rendszam||'_'||:new.Tipus||'_'||:new.Szin||'_'||:new.Kor||'_'||:new.Ar||'_'||:new:Muszaki_erv);
END;


CREATE OR REPLACE TRIGGER TriggerAutoDelete AFTER DELETE ON Auto2 FOR EACH ROW
BEGIN
    INSERT INTO AutoNaplo VALUES(sysdate, 'Törlés', :new.ID||'_'
     ||:old.Rendszam||'_'||:old.Tipus||'_'||:old.Szin||'_'||:old.Kor||'_'||:old.Ar||'_'||:old:Muszaki_erv);
END;


BEGIN
 AutoCsomag.UjAuto(17, 'SLK228','Mercedes','Piros',6,720000,TO_DATE('15-11-2026','DD-MM-YYYY'));
 END;
 
 BEGIN
     AutoCsomag.UjAuto(17, 'SLK228','Mercedes','Piros',6,720000,TO_DATE('15-11-2026','DD-MM-YYYY'));
     autocsomag.automodosit(17,'Ezüst');
END;

SELECT * FROM AutoNaplo;
