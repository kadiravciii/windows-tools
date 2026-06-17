@shift /0
@echo off
chcp 65001 > nul
cls

:main
cls
echo -------------------------------------------------------------------------------------------------------------------------------
echo                                           Kadir AVCI - Sistem Bakım ve Çözüm Araçları
echo -------------------------------------------------------------------------------------------------------------------------------
echo.
echo.
echo 1 - Cihazınızın IP bilgilerini görüntüleyin.                 			- IP yapılandırmasını öğrenin.
echo 2 - Cihazınızın Windows lisans bilgilerini öğrenin.          			- Windows lisans bilgilerini gösterir.
echo 3 - Cihazınızın Nbtstat bilgilerini görüntüleyin.            			- Ağdaki bilgisayarları gösterir.
echo 4 - Cihazınızın CPU bilgilerini inceleyin.                   			- CPU'nun temel bilgilerini gösterir.
echo 5 - Cihazınızın son format (kurulum) tarihini görüntüleyin.  			- Windows kurulum tarihini gösterir.
echo 6 - Cihazınızın bellek (RAM) kullanım durumunu kontrol edin. 			- RAM kullanım durumunu gösterir.
echo 7 - Bilgisayarınızın seri numarasını, adı, marka ve modelini öğrenin.  		- Bilgisayarın donanım bilgilerini gösterir.
echo 8 - Cihazınızdaki kullanıcı hesaplarını listeleyin.          		 	- Kullanıcı hesaplarını gösterir.
echo 9 - Depolama alanlarınızın doluluk ve boşluk durumunu kontrol edin. 		- Disk kullanımını gösterir.
echo 10 - ARP tablosunu görüntüleyin.                             			- ARP (Address Resolution Protocol) tablosunu gösterir.
echo 11 - Ağ bağlantılarınızı ve netstat bilgilerini inceleyin.   			- Ağ bağlantılarını ve aktif portları gösterir.
echo 12 - Cihazınızın IP yapılandırma bilgilerini görüntüleyin.   			- IP yapılandırma bilgilerini gösterir.
echo 13 - Cihazınızdaki disk durumunu kontrol edin.               			- Disklerin durumunu kontrol eder.
echo 14 - Bağlandığınız tüm Wi-Fi ağlarını ve şifrelerini görüntüleyin. 		- Kaydedilen Wi-Fi ağları ve şifrelerini gösterir.
echo 15 - Windows güncelleme durumu hakkında bilgi edinin.       			- Windows güncelleme bilgilerini gösterir.
echo 16 - Sabit diskinizi tarayın ve hataları düzeltin.          			- Disk hatalarını tarar ve düzeltir.
echo 17 - Cihazınızdaki RAM kullanımını optimize edin.            			- RAM optimizasyonu yapar.
echo 18 - Ping testi yaparak ağ bağlantınızı test edin.          			- Ağ bağlantısını test eder.
echo 19 - Tracert komutu ile ağ geçiş yolunu inceleyin.           			- Ağ geçiş yolunu analiz eder.
echo 20 - Nslookup komutu ile DNS sorgusu yapın.                  			- DNS sorgusu yapar.
echo 21 - Cihazınızdaki mevcut route tablosunu görüntüleyin.      			- Route tablosunu gösterir.
echo 22 - IP yapılandırmanızı serbest bırakın.                    			- IP yapılandırmasını serbest bırakır.
echo 23 - IP yapılandırmanızı yenileyin.                          			- IP yapılandırmasını yeniler.
echo 24 - Grup politikalarını güncelleyin.                        			- Grup politikalarını günceller.
echo 25 - Gereksiz dosyaları temizleyerek disk alanı kazanın.    	 		- Geçici dosyaları temizler.
echo 26 - Güvenlik duvarını kapatarak ağ erişim izinlerini düzenleyin.  		- Güvenlik duvarını kapatır.
echo 27 - Güvenlik duvarını açarak sisteminizi koruyun.           			- Güvenlik duvarını açar.
echo 28 - Disk temizliği işlemini başlatarak gereksiz dosyaları kaldırın.   		- Disk temizliği başlatır.
echo 29 - Windows sistem dosyalarını onararak olası hataları düzeltin. 		- Sistem dosyalarını onarır.
echo 30 - Network DNS önbelleğini temizleyerek bağlantı sorunlarını giderin. 	- DNS önbelleğini temizler.
echo.
echo.
echo.

set /p choice="Lütfen kullanmak istediğiniz çözüm aracını seçiniz (1-30 arası bir numara giriniz): "

:: Giriş doğrulama döngüsü
:CheckInput
:: Giriş sadece rakamlar ve 1-30 arası olmalı
echo %choice% | findstr /r "^ *[0-9][0-9]*$" >nul
if errorlevel 1 (
    msg * "Hatalı giriş! Lütfen sadece sayılar giriniz."
    goto main
)

if "%choice%" lss "1" goto InvalidChoice
if "%choice%" gtr "30" goto InvalidChoice

if "%choice%"=="1" goto IP_info
if "%choice%"=="2" goto License_info
if "%choice%"=="3" goto Nbtstat_info
if "%choice%"=="4" goto CPU_info
if "%choice%"=="5" goto ShowInstallDate
if "%choice%"=="6" goto RAM_info
if "%choice%"=="7" goto SystemInfo
if "%choice%"=="8" goto UserAccounts
if "%choice%"=="9" goto StorageInfo
if "%choice%"=="10" goto ARP_info
if "%choice%"=="11" goto Netstat_info
if "%choice%"=="12" goto IPConfig_info
if "%choice%"=="13" goto DiskInfo
if "%choice%"=="14" goto WifiPasswords
if "%choice%"=="15" goto WindowsUpdateStatus
if "%choice%"=="16" goto Chkdsk
if "%choice%"=="17" goto RAMOptimization
if "%choice%"=="18" goto PingTest
if "%choice%"=="19" goto Tracert
if "%choice%"=="20" goto Nslookup
if "%choice%"=="21" goto RouteTable
if "%choice%"=="22" goto IPRelease
if "%choice%"=="23" goto IPRenew
if "%choice%"=="24" goto GroupPolicyUpdate
if "%choice%"=="25" goto CleanTempFiles
if "%choice%"=="26" goto DisableFirewall
if "%choice%"=="27" goto EnableFirewall
if "%choice%"=="28" goto DiskCleanup
if "%choice%"=="29" goto RepairSystemFiles
if "%choice%"=="30" goto ClearDNSCache

goto end

:InvalidChoice
cls
msg * "Geçersiz seçim! Lütfen 1 ile 30 arasında bir sayı giriniz."
goto main

:IP_info
cls
echo IP Bilgisi:
ipconfig
echo.
call :WaitForKey
goto main

:License_info
cls
echo Windows Lisans Bilgisi:
slmgr /dli
echo.
call :WaitForKey
goto main

:Nbtstat_info
cls
echo Nbtstat Bilgisi:
nbtstat -n
echo.
call :WaitForKey
goto main

:CPU_info
cls
echo CPU Bilgisi:
wmic cpu get caption, deviceid, name, numberofcores, maxclockspeed
echo.
call :WaitForKey
goto main

:ShowInstallDate
cls
echo Cihazın son format tarihi (Windows kurulum tarihi):
systeminfo | findstr /C:"Original Install Date"
echo.
call :WaitForKey
goto main

:RAM_info
cls
echo Bellek (RAM) Bilgisi:
wmic OS get FreePhysicalMemory, TotalVisibleMemorySize /Value
echo.
call :WaitForKey
goto main

:SystemInfo
cls
echo Bilgisayarın Seri Numarası, Adı, Marka ve Modeli:
wmic bios get serialnumber
wmic computersystem get model, name, manufacturer
echo.
call :WaitForKey
goto main

:UserAccounts
cls
echo Kullanıcı Hesapları:
net user
echo.
call :WaitForKey
goto main

:StorageInfo
cls
echo Depolama Alanları Durumu:
wmic logicaldisk get caption, description, size, freespace
echo.
call :WaitForKey
goto main

:ARP_info
cls
echo ARP Tablosu:
arp -a
echo.
call :WaitForKey
goto main

:Netstat_info
cls
echo Netstat Bilgisi:
netstat -an
echo.
call :WaitForKey
goto main

:IPConfig_info
cls
echo IP Yapılandırması:
ipconfig /all
echo.
call :WaitForKey
goto main

:DiskInfo
cls
echo Disk Durumu:
wmic logicaldisk get caption, description, size, freespace
echo.
call :WaitForKey
goto main

:WifiPasswords
cls
echo Şimdiye Kadar Bağlandığınız Tüm Wi-Fi'ler ve Şifreleri:

for /f "skip=9 tokens=1,2 delims=:" %%i in ('netsh wlan show profiles') do @echo %%j | findstr -i -v echo | netsh wlan show profiles %%j key=clear

echo.
call :WaitForKey
goto main



:WindowsUpdateStatus
cls
echo Windows Güncelleme Durumu:
powershell Get-WmiObject -Class Win32_QuickFixEngineering
echo.
call :WaitForKey
goto main

:Chkdsk
cls
echo Sabit Diski Tara:

openfiles >nul 2>nul
if %errorlevel% neq 0 (
    echo Bu işlem için yönetici hakları gereklidir. Dosya yönetici olarak yeniden başlatılıyor...
    powershell -Command "Start-Process cmd -ArgumentList '/c %0' -Verb runAs"
    exit
)

chkdsk C: /f /r
echo.
call :WaitForKey
goto main


:RAMOptimization
cls
echo RAM Optimizasyonu Yap:
echo.
echo Ön Belleği Temizliyor...
echo.
del /q /f /s %TEMP%\*
echo.
echo RAM optimizasyonu tamamlandı.
echo.
call :WaitForKey
goto main

:PingTest
cls
echo Ping Testi Yap:
ping google.com
echo.
call :WaitForKey
goto main

:Tracert
cls
echo Tracert Testi Yap:
tracert google.com
echo.
call :WaitForKey
goto main

:Nslookup
cls
echo Nslookup Testi Yap:
nslookup google.com
echo.
call :WaitForKey
goto main

:RouteTable
cls
echo Route Tablosu:
route print
echo.
call :WaitForKey
goto main

:IPRelease
cls
echo IP Yapılandırmasını Serbest Bırak:
ipconfig /release
echo.
call :WaitForKey
goto main

:GroupPolicyUpdate
cls
echo Grup Politikalarını Güncelliyor...
gpupdate /force
echo.
call :WaitForKey
goto main

:IPRenew
cls
echo IP Yapılandırması yenileniyor...
ipconfig /renew
echo.
call :WaitForKey
goto main

:CleanTempFiles
cls
echo Gereksiz Dosyalar Temizleniyor:
del /q /f /s %TEMP%\*
echo.
call :WaitForKey
goto main

:DisableFirewall
cls
echo Güvenlik Duvarı Kapatılıyor...

openfiles >nul 2>nul
if %errorlevel% neq 0 (
    echo Bu işlem için yönetici hakları gereklidir. Dosya yönetici olarak yeniden başlatılıyor...
    powershell -Command "Start-Process cmd -ArgumentList '/c %0' -Verb runAs"
    exit
)

netsh advfirewall set allprofiles state off
echo.
call :WaitForKey
goto main


:EnableFirewall
cls
echo Güvenlik Duvarı Açılıyor...

openfiles >nul 2>nul
if %errorlevel% neq 0 (
    echo Bu işlem için yönetici hakları gereklidir. Dosya yönetici olarak yeniden başlatılıyor...
    powershell -Command "Start-Process cmd -ArgumentList '/c %0' -Verb runAs"
    exit
)

netsh advfirewall set allprofiles state on
echo.
call :WaitForKey
goto main



:DiskCleanup
cls
echo Disk Temizliği Başlatılıyor...
cleanmgr /sagerun:1
echo.
call :WaitForKey
goto main


:RepairSystemFiles
cls
echo Windows Sistem Dosyalarını Onarıyor...
sfc /scannow
echo.
call :WaitForKey
goto main

:ClearDNSCache
cls
echo Network DNS Önbelleği Temizleniyor...
ipconfig /flushdns
echo.
call :WaitForKey
goto main


:WaitForKey
echo.
echo "Hızlı Çözüm Araçları" menüsüne dönmek için "B" tuşuna basın.
echo Programı sonlandırmak için "C" tuşuna basın.
set /p choice="Lütfen bir seçenek giriniz (B: Ana Menü, C: Çıkış): "

if /i "%choice%"=="B" goto main
if /i "%choice%"=="C" goto end
goto WaitForKey

:main
cls
echo --------------------------------------------------------------------------------------------------------------------------------------
echo                                           Kadir AVCI - Sistem Bakım ve Çözüm Araçları
echo ---------------------------------------------------------------------------------------------------------------------------------------
echo.
echo.
echo 1 - Cihazınızın IP bilgilerini görüntüleyin.                 			- IP yapılandırmasını öğrenin.
echo 2 - Cihazınızın Windows lisans bilgilerini öğrenin.          			- Windows lisans bilgilerini gösterir.
echo 3 - Cihazınızın Nbtstat bilgilerini görüntüleyin.            			- Ağdaki bilgisayarları gösterir.
echo 4 - Cihazınızın CPU bilgilerini inceleyin.                   			- CPU'nun temel bilgilerini gösterir.
echo 5 - Cihazınızın son format (kurulum) tarihini görüntüleyin.  			- Windows kurulum tarihini gösterir.
echo 6 - Cihazınızın bellek (RAM) kullanım durumunu kontrol edin. 			- RAM kullanım durumunu gösterir.
echo 7 - Bilgisayarınızın seri numarasını, adı, marka ve modelini öğrenin.  		- Bilgisayarın donanım bilgilerini gösterir.
echo 8 - Cihazınızdaki kullanıcı hesaplarını listeleyin.          		 	- Kullanıcı hesaplarını gösterir.
echo 9 - Depolama alanlarınızın doluluk ve boşluk durumunu kontrol edin. 		- Disk kullanımını gösterir.
echo 10 - ARP tablosunu görüntüleyin.                             			- ARP (Address Resolution Protocol) tablosunu gösterir.
echo 11 - Ağ bağlantılarınızı ve netstat bilgilerini inceleyin.   			- Ağ bağlantılarını ve aktif portları gösterir.
echo 12 - Cihazınızın IP yapılandırma bilgilerini görüntüleyin.   			- IP yapılandırma bilgilerini gösterir.
echo 13 - Cihazınızdaki disk durumunu kontrol edin.               			- Disklerin durumunu kontrol eder.
echo 14 - Bağlandığınız tüm Wi-Fi ağlarını ve şifrelerini görüntüleyin. 		- Kaydedilen Wi-Fi ağları ve şifrelerini gösterir.
echo 15 - Windows güncelleme durumu hakkında bilgi edinin.       			- Windows güncelleme bilgilerini gösterir.
echo 16 - Sabit diskinizi tarayın ve hataları düzeltin.          			- Disk hatalarını tarar ve düzeltir.
echo 17 - Cihazınızdaki RAM kullanımını optimize edin.            			- RAM optimizasyonu yapar.
echo 18 - Ping testi yaparak ağ bağlantınızı test edin.          			- Ağ bağlantısını test eder.
echo 19 - Tracert komutu ile ağ geçiş yolunu inceleyin.           			- Ağ geçiş yolunu analiz eder.
echo 20 - Nslookup komutu ile DNS sorgusu yapın.                  			- DNS sorgusu yapar.
echo 21 - Cihazınızdaki mevcut route tablosunu görüntüleyin.      			- Route tablosunu gösterir.
echo 22 - IP yapılandırmanızı serbest bırakın.                    			- IP yapılandırmasını serbest bırakır.
echo 23 - IP yapılandırmanızı yenileyin.                          			- IP yapılandırmasını yeniler.
echo 24 - Grup politikalarını güncelleyin.                        			- Grup politikalarını günceller.
echo 25 - Gereksiz dosyaları temizleyerek disk alanı kazanın.    	 		- Geçici dosyaları temizler.
echo 26 - Güvenlik duvarını kapatarak ağ erişim izinlerini düzenleyin.  		- Güvenlik duvarını kapatır.
echo 27 - Güvenlik duvarını açarak sisteminizi koruyun.           			- Güvenlik duvarını açar.
echo 28 - Disk temizliği işlemini başlatarak gereksiz dosyaları kaldırın.   		- Disk temizliği başlatır.
echo 29 - Windows sistem dosyalarını onararak olası hataları düzeltin. 		- Sistem dosyalarını onarır.
echo 30 - Network DNS önbelleğini temizleyerek bağlantı sorunlarını giderin. 	- DNS önbelleğini temizler.
echo.
echo.
echo.
echo.

set /p choice="Lütfen kullanmak istediğiniz çözüm aracını seçiniz (1-30 arası bir numara giriniz): "

:: Giriş doğrulama döngüsü
:CheckInput
:: Giriş sadece rakamlar ve 1-30 arası olmalı
echo %choice% | findstr /r "^ *[0-9][0-9]*$" >nul
if errorlevel 1 (
    msg * "Hatalı giriş! Lütfen sadece sayılar giriniz."
    goto main
)

if "%choice%" lss "1" goto InvalidChoice
if "%choice%" gtr "30" goto InvalidChoice

if "%choice%"=="1" goto IP_info
if "%choice%"=="2" goto License_info
if "%choice%"=="3" goto Nbtstat_info
if "%choice%"=="4" goto CPU_info
if "%choice%"=="5" goto ShowInstallDate
if "%choice%"=="6" goto RAM_info
if "%choice%"=="7" goto SystemInfo
if "%choice%"=="8" goto UserAccounts
if "%choice%"=="9" goto StorageInfo
if "%choice%"=="10" goto ARP_info
if "%choice%"=="11" goto Netstat_info
if "%choice%"=="12" goto IPConfig_info
if "%choice%"=="13" goto DiskInfo
if "%choice%"=="14" goto WifiPasswords
if "%choice%"=="15" goto WindowsUpdateStatus
if "%choice%"=="16" goto Chkdsk
if "%choice%"=="17" goto RAMOptimization
if "%choice%"=="18" goto PingTest
if "%choice%"=="19" goto Tracert
if "%choice%"=="20" goto Nslookup
if "%choice%"=="21" goto RouteTable
if "%choice%"=="22" goto IPRelease
if "%choice%"=="23" goto IPRenew
if "%choice%"=="24" goto GroupPolicyUpdate
if "%choice%"=="25" goto CleanTempFiles
if "%choice%"=="26" goto DisableFirewall
if "%choice%"=="27" goto EnableFirewall
if "%choice%"=="28" goto DiskCleanup
if "%choice%"=="29" goto RepairSystemFiles
if "%choice%"=="30" goto ClearDNSCache

goto end

:InvalidChoice
cls
goto main

:end
exit
