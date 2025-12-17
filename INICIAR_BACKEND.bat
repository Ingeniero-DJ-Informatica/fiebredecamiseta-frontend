@echo off
echo ========================================
echo INICIAR BACKEND - SPRING BOOT
echo ========================================
echo.

echo [1/3] Deteniendo procesos que usan el puerto 8080...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080 ^| findstr LISTENING') do (
    echo   Deteniendo proceso PID: %%a
    taskkill /F /PID %%a >nul 2>&1
)
echo   Deteniendo todos los procesos Java...
taskkill /F /IM java.exe >nul 2>&1
timeout /t 3 /nobreak >nul
echo ✓ Procesos detenidos

echo.
echo [2/3] Verificando puerto 8080...
netstat -ano | findstr :8080 >nul
if %errorlevel% == 0 (
    echo ⚠ Puerto 8080 aun ocupado, esperando...
    timeout /t 3 /nobreak >nul
    netstat -ano | findstr :8080 >nul
    if %errorlevel% == 0 (
        echo ✗ ERROR: Puerto 8080 sigue ocupado
        echo   Ejecuta manualmente: taskkill /F /IM java.exe
        pause
        exit /b 1
    )
)
echo ✓ Puerto 8080 libre

echo.
echo [3/3] Iniciando backend...
echo.
cd /d "%~dp0"
call mvnw.cmd spring-boot:run
