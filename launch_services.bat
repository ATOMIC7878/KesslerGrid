@echo off
echo ========================================================
echo  KESSLERGRID: 3-TIER SERVICE STARTUP SEQUENCE
echo ========================================================
echo.
echo [1/3] Launching Hardhat Local EVM Node (Port 8545)...
start "KesslerGrid: Local EVM Blockchain (Hardhat)" cmd /k "title KesslerGrid: Local EVM Blockchain (Hardhat) && cd /d ""%~dp0"" && color 0A && echo ======================================================== && echo  KESSLERGRID: LOCAL EVM BLOCKCHAIN (PORT 8545) && echo ======================================================== && npx hardhat node"

ping 127.0.0.1 -n 5 >nul

echo [2/3] Launching SQLite Event Indexer and Backend (Port 5000)...
start "KesslerGrid: SQLite Event Indexer and Backend" cmd /k "title KesslerGrid: SQLite Event Indexer and Backend && cd /d ""%~dp0"" && color 0B && echo ======================================================== && echo  KESSLERGRID: SQLITE EVENT INDEXER AND BACKEND (PORT 5000) && echo ======================================================== && npm run start:backend"

ping 127.0.0.1 -n 4 >nul

echo [3/3] Launching React / Vite UI (Port 5173)...
start "KesslerGrid: React Vite UI" cmd /k "title KesslerGrid: React Vite UI && cd /d ""%~dp0"" && color 0E && echo ======================================================== && echo  KESSLERGRID: REACT/VITE DASHBOARD UI (PORT 5173) && echo ======================================================== && npm run dev"

echo.
echo All 3 services launched in separate windows!
