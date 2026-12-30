@echo off
setlocal
cd /d "%~dp0"
node -e "if(parseInt(process.versions.node) < 24)process.exit(1)" || (echo Install Node.js 24 LTS first. & pause & exit /b 1)
if not exist node_modules\vinext\dist\cli.js (
 call npm ci
 if errorlevel 1 goto fail
)
if not exist dist\server\wrangler.json (
 call npm run build
 if errorlevel 1 goto fail
)
node scripts/setup-local.mjs
if errorlevel 1 goto fail
call npm start
if errorlevel 1 goto fail
exit /b 0
:fail
echo Read the error above and the troubleshooting notes in README.md.
pause
exit /b 1
