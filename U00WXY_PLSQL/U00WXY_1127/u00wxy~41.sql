CREATE OR REPLACE PROCEDURE Szamol (a int, muv varchar, b int) is
    ert float;
    jel char(l);
    hibas_muvelet exception;
BEGIN
    CASE muv
        WHEN 'meg' THEN BEGIN ert:= a + b; jel:='+';END;
        WHEN 'bol' THEN BEGIN ert:= a - b; jel:='-';END;
        WHEN 'szor' THEN BEGIN ert:= a * b; jel:='*';END;
        WHEN 'oszt' THEN BEGIN ert:= a / b; jel:='/';END;
        ELSE RAISE hibas_muvelt;
    END CASE;
    dbms_output.put_line('a||jel||b||' = '||ert);
EXCEPTION
    WHEN hibas_muvelet THEN
    dbms_output.put_line('Hibás műveéleet! Lehet: meg,bol,szor, oszt!');
end;

BEGIN
SZAMOL(3,'szer',5);
END;