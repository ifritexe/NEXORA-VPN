$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$f=New-Object Windows.Forms.Form
$f.Text='NEXORA VPN 2.2'
$f.ClientSize='460,490'
$f.StartPosition='CenterScreen'
$f.FormBorderStyle='FixedSingle'
$f.MaximizeBox=$false
$f.BackColor='#10141C'
$f.ForeColor='White'
function item($type,$title,$x,$y,$w,$h,$size){
 $o=New-Object ('Windows.Forms.'+$type)
 $o.Location=New-Object Drawing.Point($x,$y)
 $o.Size=New-Object Drawing.Size($w,$h)
 $o.Font=New-Object Drawing.Font('Segoe UI',$size)
 $o.Text=$title
 if($type -eq 'Button'){
 $o.FlatStyle='Flat'
 $o.FlatAppearance.BorderSize=0
 $o.BackColor='#283142'
 $o.Cursor='Hand'
 }
 $f.Controls.Add($o)
 return $o
}
$logo=item Label 'N E X O R A    /    VPN' 84 23 355 40 17
$logo.ForeColor='#E8C483'
$stream=[IO.MemoryStream]::new([Convert]::FromBase64String('@ICON@'))
$picture=item PictureBox '' 28 13 48 48 10
$picture.Image=[Drawing.Bitmap]::new($stream)
$picture.SizeMode='Zoom'
$f.Icon=[Drawing.Icon]::FromHandle($picture.Image.GetHicon())
$label=item Label 'VPN Gate   /   Ülke ve sunucu' 28 75 410 25 10
$list=item ComboBox '' 30 104 400 35 11
$list.DropDownStyle='DropDownList'
$status=item Label 'Sunucular yükleniyor…' 28 151 410 58 11
$status.ForeColor='#68E8BE'
$ip=item Label 'Dış IPv4   /   sorgulanıyor' 28 216 410 27 10
$on=item Button 'Bağlan' 30 260 192 50 12
$on.BackColor='#E8C483'
$on.ForeColor='#10141C'
$off=item Button 'Bağlantıyı kes' 238 260 192 50 11
$refresh=item Button 'Listeyi yenile' 30 324 192 40 10
$check=item Button 'IP kontrolü' 238 324 192 40 10
$note=item Label 'Gönüllü sunucular kayıt tutar. Hassas işlemler için kullanma. Ping, VPN Gate ölçümüdür. IP sorgusu ipify veya AWS üzerinden yapılır. Pencereyi kapatmak VPN bağlantısını kesmez.' 28 385 410 95 10
$note.ForeColor='#B3BED0'
$state=@{busy=$false;servers=@();connected=$false;name='Nexora-Gate-2';last=''}
$worker={
 param($action,$choices,$name)
 $ErrorActionPreference='Stop'
 [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
 $result=@{rows=@();msg='Bağlı değil.';addr='';active=$false}
 function current {Get-VpnConnection -Name $name -ErrorAction SilentlyContinue}
 try{
 if($action -eq 'load'){
 $raw=(Invoke-WebRequest -UseBasicParsing -Uri 'https://www.vpngate.net/api/iphone/' -TimeoutSec 15).Content
 if($raw -is [byte[]]){$raw=[Text.Encoding]::UTF8.GetString($raw)}
 $rows=foreach($line in ($raw -split '\r?\n')){
 $v=$line -split ',',15
 if($v.Count -lt 15 -or $v[0] -notmatch '^[a-z0-9-]{1,63}$' -or $v[6] -notmatch '^[A-Z]{2}$' -or $v[2] -notmatch '^\d{1,12}$'){continue}
 $server=$v[0]+'.opengw.net'
 try{$country=[Globalization.RegionInfo]::new($v[6]).DisplayName}catch{$country=$v[6]}
 $lag='?'
 if($v[3] -match '^\d{1,5}$'){$lag=$v[3]}
 $port=443
 try{
 $cfg=[Text.Encoding]::ASCII.GetString([Convert]::FromBase64String($v[14]))
 if($cfg -match '(?im)^proto\s+tcp' -and $cfg -match '(?im)^remote\s+\S+\s+(\d{1,5})\b'){
 $n=[int]$Matches[1]
 if($n -in 443,992,1194,5555){$port=$n}
 }
 }catch{}
 if($port -ne 443){$server+=':'+$port}
 [pscustomobject]@{target=$server;country=$country;rank=[long]$v[2];title=($country+'   /   '+$lag+' ms   /   '+$v[0])}
 }
 $result.rows=@($rows | Sort-Object rank -Descending)
 if(!$result.rows.Count){throw 'Liste boş. VPN Gate erişimini kontrol et.'}
 $result.msg=([string]$result.rows.Count)+' sunucu adayı bulundu. Bağlı değil.'
 }
 if($action -eq 'connect'){
 $result.msg='Bağlantı kurulamadı.'
 foreach($s in $choices){
 $p=current
 if($p -and $p.ConnectionStatus -ne 'Disconnected'){break}
 if($s.target -notmatch '^[a-z0-9-]+\.opengw\.net(:[0-9]{1,5})?$'){throw 'Geçersiz adres.'}
 if(!$p){
 Add-VpnConnection -Name $name -ServerAddress $s.target -TunnelType Sstp -AuthenticationMethod MSChapv2 -EncryptionLevel Required -SplitTunneling:$false -Force | Out-Null
 }else{
 if($p.TunnelType -ne 'Sstp' -or $p.ServerAddress -notmatch '^[a-z0-9-]+\.opengw\.net(:[0-9]{1,5})?$'){throw 'Profil adı kullanımda.'}
 Set-VpnConnection -Name $name -ServerAddress $s.target -SplitTunneling:$false -Force | Out-Null
 }
 & ($env:SystemRoot+'\System32\rasdial.exe') $name vpn vpn | Out-Null
 $code=$LASTEXITCODE
 if($code -eq 0){break}
 $result.msg='Windows VPN hatası '+$code+'. Farklı bir sunucu dene.'
 }
 }
 if($action -eq 'stop'){
 & ($env:SystemRoot+'\System32\rasdial.exe') $name /disconnect | Out-Null
 $result.msg='Bağlı değil.'
 }
 }catch{$result.msg=$_.Exception.Message}
 $p=current
 if($p -and $p.ConnectionStatus -eq 'Connected'){
 $result.active=$true
 $result.msg='VPN bağlı   /   '+$p.ServerAddress
 }
 if($action -in 'connect','stop'){Start-Sleep -Milliseconds 1700}
 foreach($url in @('https://api.ipify.org','https://checkip.amazonaws.com/','https://api.ipify.org')){
 try{
 $a=([string](Invoke-RestMethod -Uri $url -TimeoutSec 4 -ErrorAction Stop)).Trim()
 if($a -match '^([0-9]{1,3}\.){3}[0-9]{1,3}$'){
 $result.addr=([ipaddress]$a).IPAddressToString
 break
 }
 }catch{}
 Start-Sleep -Milliseconds 500
 }
 return $result
}
function controls {
 $on.Enabled=(!$state.busy -and !$state.connected -and $state.servers.Count -gt 0)
 $list.Enabled=$on.Enabled
 $off.Enabled=(!$state.busy -and $state.connected)
 $check.Enabled= !$state.busy
 $refresh.Enabled= !$state.busy
}
function runTask($action){
 if($state.busy){return}
 $choices=@()
 if($action -eq 'connect'){
 if($list.SelectedIndex -gt 0){$choices=@($state.servers[($list.SelectedIndex-1)])}
 else{$choices=@($state.servers | Sort-Object rank -Descending | Select-Object -First 3)}
 }
 $state.busy=$true
 controls
 $status.Text=@{load='Sunucular yükleniyor…';connect='Bağlanıyor…';stop='Bağlantı kesiliyor…';check='Durum kontrol ediliyor…'}[$action]
 $ip.Text='Dış IPv4   /   sorgulanıyor'
 $state.ps=[System.Management.Automation.PowerShell]::Create()
 [void]$state.ps.AddScript($worker.ToString()).AddArgument($action).AddArgument($choices).AddArgument($state.name)
 $state.handle=$state.ps.BeginInvoke()
}
$t=New-Object Windows.Forms.Timer
$t.Interval=500
$t.add_Tick({
 if(!$state.busy){
 if($state.connected -and (Get-Date) -gt $state.next){
 $state.next=(Get-Date).AddSeconds(6)
 $p=Get-VpnConnection -Name $state.name -ErrorAction SilentlyContinue
 if(!$p -or $p.ConnectionStatus -ne 'Connected'){
 $state.connected=$false
 $status.Text='Bağlantı kesildi.'
 $ip.Text='IP kontrolü düğmesine bas.'
 controls
 }
 }
 return
 }
 if(!$state.handle.IsCompleted){return}
 try{
 $out=$state.ps.EndInvoke($state.handle)
 $r=$out[$out.Count-1]
 if(!$r){throw 'İşlem tamamlanamadı.'}
 if($r.rows.Count){
 $state.servers=@($r.rows | Sort-Object country,@{Expression='rank';Descending=$true})
 $list.Items.Clear()
 [void]$list.Items.Add('Otomatik   /   En yüksek puanlı 3 adayı dene')
 foreach($s in $state.servers){[void]$list.Items.Add($s.title)}
 $list.SelectedIndex=0
 }
 $state.connected=$r.active
 $state.next=(Get-Date).AddSeconds(6)
 $status.Text=$r.msg
 if(!$r.addr){
 $ip.ForeColor='#E8C483'
 $ip.Text='Dış IPv4 doğrulanamadı. Yeniden kontrol et.'
 }else{
 $ip.ForeColor='White'
 $ip.Text='Dış IPv4   /   '+$r.addr
 if(!$r.active){$state.last=$r.addr}
 elseif($state.last){
 if($state.last -eq $r.addr){$ip.Text+='   •   IP değişmedi';$ip.ForeColor='#E8C483'}
 else{$ip.Text+='   •   IP değişti'}
 }
 }
 }catch{$status.Text=$_.Exception.Message}
 finally{$state.ps.Dispose();$state.busy=$false;controls}
})
$on.add_Click({runTask 'connect'})
$off.add_Click({runTask 'stop'})
$check.add_Click({runTask 'check'})
$refresh.add_Click({runTask 'load'})
$f.add_Shown({runTask 'load';$t.Start()})
$f.add_FormClosing({param($sender,$eventArgs)
 if($state.busy){$eventArgs.Cancel=$true;$status.Text='Kapatmak için işlemin bitmesini bekle.'}
})
[void]$f.ShowDialog()
$t.Dispose()
