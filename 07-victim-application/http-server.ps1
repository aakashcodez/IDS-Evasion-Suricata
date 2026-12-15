
$logFile = "C:\IDS-Lab\http-requests.log"
$maxBodySize = 5MB

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://192.168.101.20:8080/")
$listener.Start()

Write-Host "IDS Lab HTTP Server v2 started"
Write-Host "Listening on 192.168.101.20:8080"
Write-Host "Logging to $logFile"

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request

        $memory = [System.IO.MemoryStream]::new()
        $sha256 = [System.Security.Cryptography.SHA256]::Create()

        try {
            $chunk = New-Object byte[] 8192
            $total = 0

            while (($read = $request.InputStream.Read(
                $chunk, 0, $chunk.Length
            )) -gt 0) {
                $total += $read

                if ($total -gt $maxBodySize) {
                    throw "Request body exceeds lab size limit"
                }

                $memory.Write($chunk, 0, $read)
            }

            $body = $memory.ToArray()

            $bodyHash = [BitConverter]::ToString(
                $sha256.ComputeHash($body)
            ).Replace("-", "").ToLower()

            $entry = [ordered]@{
                timestamp = [DateTime]::UtcNow.ToString("o")
                source_ip = $request.RemoteEndPoint.Address.ToString()
                source_port = $request.RemoteEndPoint.Port
                method = $request.HttpMethod
                raw_url = $request.RawUrl
                absolute_path = $request.Url.AbsolutePath
                user_agent = $request.UserAgent
                content_type = $request.ContentType
                declared_length = $request.ContentLength64
                received_bytes = $body.Length
                body_sha256 = $bodyHash
                multipart = (
                    $request.ContentType -like "multipart/form-data*"
                )
            }

            $logEntry = $entry | ConvertTo-Json -Compress

            Add-Content -Path $logFile -Value $logEntry
            Write-Host $logEntry

            $responseText = @{
                status = "received"
                received_bytes = $body.Length
                body_sha256 = $bodyHash
            } | ConvertTo-Json -Compress

            $buffer = [System.Text.Encoding]::UTF8.GetBytes(
                $responseText
            )

            $context.Response.StatusCode = 200
            $context.Response.ContentType = "application/json"
            $context.Response.ContentLength64 = $buffer.Length

            if ($request.HttpMethod -ne "HEAD") {
                $context.Response.OutputStream.Write(
                    $buffer, 0, $buffer.Length
                )
            }
        }
        catch {
            Write-Warning $_.Exception.Message

            try {
                $context.Response.StatusCode = 400
            }
            catch {}
        }
        finally {
            $memory.Dispose()
            $sha256.Dispose()
            $context.Response.Close()
        }
    }
}
finally {
    $listener.Stop()
    $listener.Close()
}
