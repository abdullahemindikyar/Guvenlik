# 2026 ana klasörünü oluştur
New-Item -ItemType Directory -Path "2026" -Force | Out-Null

# 1'den 16'ya kadar klasör ve dosyaları oluştur
for ($i = 1; $i -le 16; $i++) {
    $numara = $i.ToString("D2")
    $bolumYolu = "2026/BOLUM$numara"
    $uygulamaYolu = "$bolumYolu/Uygulama-$numara"

    # Bölüm ve Uygulama klasörlerini oluştur
    New-Item -ItemType Directory -Path $uygulamaYolu -Force | Out-Null

    # Bölüm README dosyasını oluştur
    @"
# Bölüm $numara Çalışma Alanı

Bu klasör, Bölüm $numara kapsamında yapılacak rapor, sunum, uygulama ve sınav çalışmalarını içerir.
"@ | Set-Content -Path "$bolumYolu/README.md" -Encoding UTF8

    # Şablon dosyalarını oluştur
    New-Item -ItemType File -Path "$bolumYolu/Rapor-$numara.md" -Force | Out-Null
    New-Item -ItemType File -Path "$bolumYolu/Sunum-$numara.md" -Force | Out-Null
    New-Item -ItemType File -Path "$bolumYolu/Sinav-$numara.md" -Force | Out-Null

    # Uygulama README dosyasını oluştur
    @"
# Uygulama $numara Dosyaları

Öğrenciler uygulama kodlarını veya dosyalarını bu klasöre yüklemelidir.
"@ | Set-Content -Path "$uygulamaYolu/README.md" -Encoding UTF8
}

Write-Host "Klasör yapısı başarıyla oluşturuldu!"
