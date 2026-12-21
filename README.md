# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner
Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.

## Log analysis

Run from the project root:
	
	bash scripts/analyze-demo.sh

The report is saved in reports/demo-errors.txt


## L1 övningsuppgift
Skriptet läser database.log
Rapporten error ligger i mappen reports

Detta visar allt som finns i database.log
	cat logs/database.log

Detta kör skriptet när det är klart
	bash scripts/analyze-log.sh

Detta visar vad som finns i rapporten, endast error rader
	cat reports/error.txt

Detta visar hur många rader det finns
	wc -l reports/errors.txt
	
