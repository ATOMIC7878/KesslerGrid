@echo off
title KesslerGrid: SQLite Event Indexer and Backend
cd /d "%~dp0"
color 0B
echo ========================================================
echo  KESSLERGRID: SQLITE EVENT INDEXER AND BACKEND (PORT 5000)
echo ========================================================
npm run start:backend
pause
