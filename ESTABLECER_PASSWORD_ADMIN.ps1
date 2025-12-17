# Script PowerShell para establecer password de administrador
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Establecer Password de Administrador" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Este script establece la contraseña 'admin123' para el usuario admin@fiebredecamiseta.com" -ForegroundColor Yellow
Write-Host ""
Write-Host "Asegúrate de que el backend esté ejecutándose en http://localhost:8081" -ForegroundColor Yellow
Write-Host ""

$body = @{
    email = "admin@fiebredecamiseta.com"
    password = "admin123"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/reset-password" `
        -Method Post `
        -ContentType "application/json" `
        -Body $body
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "Password establecido exitosamente!" -ForegroundColor Green
    Write-Host "Respuesta: $($response | ConvertTo-Json)" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
} catch {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "Error al establecer password:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Verifica que:" -ForegroundColor Yellow
    Write-Host "1. El backend esté ejecutándose en http://localhost:8081" -ForegroundColor Yellow
    Write-Host "2. El usuario admin@fiebredecamiseta.com exista en la BD" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Red
}

Write-Host ""
Read-Host "Presiona Enter para continuar"
