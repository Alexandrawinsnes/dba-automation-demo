#!/usr/bin/env bash

Mkdir -p reports
grep -E '^[0-9-]+ [0-9:]+ ERROR ' \
	logs/database.log > reports/database-log.txt
