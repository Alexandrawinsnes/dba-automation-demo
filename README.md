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


## Lektion 1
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
	

## Lektion 2
Mitt skript 'scripts/configure.sh' ska ändra 'backup_enabled=false' till 'true' i 'config/database.conf'


Detta startar jag med för att se att utgångsläget stämde, resultatet ska bli 'backup_enabled=false'
	grep '^backup_enabled=' config/database.conf

	
Förhandsgranska ändringen med sed utan -i, filen skrivs ut med ändringen men detta ändrar ingenting i filen
	sed 's/^backup_enabled=false/backup_enabled=true/' config/database.conf


Skapar skriptet scripts/configure.sh, i skriptet är raderna nedan det viktigaste. 

Detta ändrar backup_enabled=false till true och sparar även originalet (en säkerhetskopia). 
	sed -i.bak 's/^backup_enabled=false/backup_enabled=true/' "$config" || exit 1
Detta flyttar min säkerhetskopia till 'backups'
	mv "$config.bak" backups/database-before-backup.conf || exit 1


Kör sedan skriptet
Skriptet körs från projektroten
	bash scripts/configure.sh

Kontrollera resultatet
Med denna ska vi nu se att false har ändrats till true och att inget annat i filen har ändrats
	grep '^backup_enabled=' config/database.conf
jämför originalet
	diff -u backups/database-before-backup.conf config/database.conf


## Lektion 3
Ansible

Playbooken som används är ansible/playbook.yml som jag skapat nu tillsammans med ansible/inventory.yml
 
Det playbooken gör är att skapa en katalog backups/managed med rättighet 0750 och ändrar max_connections till 150 i config/database.conf och rättighet 0640. 
Vi lämnar andra rader oförändrade.

Vi kör från projektroten:
Innan vi kör skriptet testar vi för att se att det ser korrekt ut

SKa få resultat: ansible/playbook.yml
	ansible-playbook -i ansible/inventory.yml ansible/playbook.yml --syntax-check

Resultat: OK=2 Changed=2, detta steg visar vad som ändras utan att ändra något
	ansible-playbook -i ansible/inventory.yml ansible/playbook.yml --check --diff

Kör, kommer bli OK=2 Changed=2 Failed=0
	ansible-playbook -i ansible/inventory.yml ansible/playbook.yml	
Detta betyder att katalogen är skapad och max_connections är ändrad


För att kontrollera resultat:
Kollar på rättigheter
	ls -ld backups/managed
	ls -l config/database.conf
Ska bli max_connections=150
	grep '^max_connections=' config/database.conf

Kör sedan igen
Ska få ok=2 changed=0 failed=0
	ansible-playbook -i ansible/inventory.yml ansible/playbook.yml


## Lektion 4
