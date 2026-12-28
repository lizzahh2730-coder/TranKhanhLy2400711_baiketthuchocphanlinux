#!/bin/bash
FILE="$HOME/khanhly_2400711/dulieu/nhanvien.csv"
if [ ! -f "$FILE"]; then
echo "Khong tim thay file nhanvien.csv"
exit 1
fi

echo "===== BANG TINH THU NHAP NHAN VIEN ====="
echo "Ho ten | Tong thu nhap"
echo "-----------------------------------------"

awk -F',' 'NR > 1 {
tong = $3 + $4
printf "%s | %.of\n", $1, tong
}' "$FILE"

