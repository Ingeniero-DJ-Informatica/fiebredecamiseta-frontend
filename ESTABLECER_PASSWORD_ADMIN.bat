@echo off
echo ========================================
echo Establecer Password de Administrador
echo ========================================
echo.
echo Este script establece la contraseña "admin123" para el usuario admin@fiebredecamiseta.com
echo.
echo Asegurate de que el backend este ejecutandose en http://localhost:8081
echo.
pause

curl -X POST http://localhost:8081/api/auth/reset-password ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"admin@fiebredecamiseta.com\",\"password\":\"admin123\"}"

echo.
echo.
echo ========================================
if %ERRORLEVEL% EQU 0 (
    echo Password establecido exitosamente!
) else (
    echo Error al establecer password. Verifica que:
    echo 1. El backend este ejecutandose
    echo 2. El usuario admin@fiebredecamiseta.com exista en la BD
)
echo ========================================
pause
