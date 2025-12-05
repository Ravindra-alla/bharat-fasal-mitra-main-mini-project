# Start Backend Server
Write-Host "Starting Backend Server..."
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\Users\ALLA NAGA RAVINDRA\Desktop\bharat-fasal-mitra-main\bharat-fasal-mitra-main\backend'; `$env:MONGODB_URI='mongodb://localhost:27017/bharat-fasal-mitra'; `$env:JWT_SECRET='your-super-secret-jwt-key'; `$env:FRONTEND_URL='http://localhost:5173'; node server.js"

# Wait a moment
Start-Sleep -Seconds 3

# Start Frontend Server
Write-Host "Starting Frontend Server..."
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\Users\ALLA NAGA RAVINDRA\Desktop\bharat-fasal-mitra-main\bharat-fasal-mitra-main'; npm run dev"

Write-Host "Servers are starting..."
Write-Host "Backend will be available at: http://localhost:5000"
Write-Host "Frontend will be available at: http://localhost:5173"

