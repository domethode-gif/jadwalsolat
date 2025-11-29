#!/bin/bash
# Jadwal Sholat otomatis by elesssghifari

YEAR=$(date +%Y)
MONTH=$(date +%m)
DAY=$(date +%d)
DAYNAME=$(date +%A)

# Mapping hari ke bahasa Indonesia
case $DAYNAME in
  Monday) HARI="Senin" ;;
  Tuesday) HARI="Selasa" ;;
  Wednesday) HARI="Rabu" ;;
  Thursday) HARI="Kamis" ;;
  Friday) HARI="Jumat" ;;
  Saturday) HARI="Sabtu" ;;
  Sunday) HARI="Minggu" ;;
esac

NOW="$HARI, $DAY/$MONTH/$YEAR, $(date +%H:%M)"

# ID kota (contoh Kab. Malang = 1614)
CITY_ID=1614
URL="https://api.myquran.com/v2/sholat/jadwal/$CITY_ID/$YEAR/$MONTH/$DAY"

# Ambil data & format JSON
curl -s "$URL" | jq -r --arg now "$NOW" '
{
  Creator: "myquran.com",
  Modification: "elesssghifari",
  datetime: $now,
  lokasi: .data.lokasi,
  daerah: .data.daerah,
  imsak: .data.jadwal.imsak,
  subuh: .data.jadwal.subuh,
  terbit: .data.jadwal.terbit,
  dhuha: .data.jadwal.dhuha,
  dzuhur: .data.jadwal.dzuhur,
  ashar: .data.jadwal.ashar,
  maghrib: .data.jadwal.maghrib,
  isya: .data.jadwal.isya
}
' > jadwalsolat.json
