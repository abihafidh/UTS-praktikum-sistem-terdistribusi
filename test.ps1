echo "Testing GET /api/info (Load Balancing)"
for ($i=1; $i -le 10; $i++) {
    $response = Invoke-RestMethod -Uri "http://localhost:8100/api/info"
    Write-Output "Request $i handled by: $($response.server)"
}

echo ""
echo "Testing POST /api/items (Add Data)"
$postData = @{
    name = "Test Item"
    description = "This is a test item from PowerShell"
} | ConvertTo-Json

$postResponse = Invoke-RestMethod -Uri "http://localhost:8100/api/items" -Method Post -Body $postData -ContentType "application/json"
Write-Output "Item created successfully on server: $($postResponse.server)"
Write-Output "Data:"
$postResponse.data | ConvertTo-Json

echo ""
echo "Testing GET /api/items (Get Data)"
$getResponse = Invoke-RestMethod -Uri "http://localhost:8100/api/items"
Write-Output "Data retrieved from server: $($getResponse.server)"
$getResponse.data | ConvertTo-Json
