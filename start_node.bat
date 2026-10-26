@echo off
title KesslerGrid: Local EVM Blockchain (Hardhat)
cd /d "%~dp0"
color 0A
echo ========================================================
echo  KESSLERGRID: LOCAL EVM BLOCKCHAIN (PORT 8545)
echo ========================================================
call npx hardhat node
pause
