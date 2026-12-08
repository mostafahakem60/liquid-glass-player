#!/bin/bash
# build_apk.sh — سكريبت بناء سريع لإنتاج APK

set -e

echo "[1/4] تنظيف المشروع..."
flutter clean

echo "[2/4] جلب التبعيات..."
flutter pub get

echo "[3/4] بناء APK (Debug)..."
flutter build apk --debug --split-per-abi

echo "[4/4] بناء APK (Release)..."
flutter build apk --release --split-per-abi

echo "=============================="
echo "تم البناء بنجاح."
echo "ملفات APK موجودة في:"
echo "  build/app/outputs/flutter-apk/"
echo "=============================="
