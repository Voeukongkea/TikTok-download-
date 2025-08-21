#!/data/data/com.termux/files/usr/bin/bash

echo "📥 Installing KEA TikTok Tool..."

pkg update -y && pkg upgrade -y
pkg install -y python ffmpeg curl -y
pip install -U yt-dlp

mkdir -p /sdcard/DCIM/TikTok

cat > $PREFIX/bin/KEA.tiktok << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
clear

yellow="\033[1;33m"
blue="\033[1;34m"
green="\033[1;32m"
red="\033[1;31m"
reset="\033[0m"

echo -e "${yellow}"
echo "===================================="
echo "            ＫＯＮＧＫＥＡ"
echo " TikTok Video Downloader Menu Tool"
echo "===================================="
echo -e "${reset}"

echo -e "${blue}[1] Download from Profile${reset}"
echo -e "${blue}[2] Download from Video Link${reset}"
echo -e "${red}[3] Exit${reset}"
echo ""
read -p "Select option: " opt

success=0
fail=0

case $opt in
  1)
    read -p "Enter TikTok username (@username): " user
    yt-dlp -o "/sdcard/DCIM/TikTok/%(title)s.%(ext)s" https://www.tiktok.com/$user && success=$((success+1)) || fail=$((fail+1))
    ;;
  2)
    read -p "Enter TikTok video link: " link
    yt-dlp -o "/sdcard/DCIM/TikTok/%(title)s.%(ext)s" "$link" && success=$((success+1)) || fail=$((fail+1))
    ;;
  3)
    echo -e "${green}Bye Bye 👋${reset}"
    exit 0
    ;;
  *)
    echo -e "${red}[!] Invalid choice${reset}"
    ;;
esac

echo ""
echo -e "${green}Downloaded: $success videos${reset}"
echo -e "${red}Failed: $fail videos${reset}"
echo -e "${yellow}Saved in: /sdcard/DCIM/TikTok/${reset}"
EOF

chmod +x $PREFIX/bin/KEA.tiktok
echo "✅ Installed successfully!"
echo "👉 Run with: KEA.tiktok"
