#!/bin/bash

# Değişkenler
APP_NAME="flatpak-yoneticisi"
VERSION="1.0.0"
MAINTAINER="Adiniz <eposta@adresiniz.com>"
DESCRIPTION="PyQt6 ile yazilmis basit Flatpak paket yoneticisi."

# Çalışma dizinini temizle ve oluştur
BUILD_DIR="package_build"
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/usr/bin
mkdir -p $BUILD_DIR/usr/share/$APP_NAME
mkdir -p $BUILD_DIR/usr/share/applications
mkdir -p $BUILD_DIR/DEBIAN

# 1. Ana Python dosyasını kopyala
cp flatpakyon.py $BUILD_DIR/usr/share/$APP_NAME/

# 2. Çalıştırıcı script (Launcher) oluştur
cat <<EOF > $BUILD_DIR/usr/bin/$APP_NAME
#!/bin/bash
python3 /usr/share/$APP_NAME/flatpakyon.py "\$@"
EOF
chmod +x $BUILD_DIR/usr/bin/$APP_NAME

# 3. Masaüstü kısayolu (.desktop) oluştur
cat <<EOF > $BUILD_DIR/usr/share/applications/$APP_NAME.desktop
[Desktop Entry]
Name=Flatpak Yöneticisi
Exec=$APP_NAME
Icon=system-software-install
Type=Application
Categories=System;Settings;
Terminal=false
EOF

# 4. Kontrol dosyası (Control file) oluştur
cat <<EOF > $BUILD_DIR/DEBIAN/control
Package: $APP_NAME
Version: $VERSION
Section: utils
Priority: optional
Architecture: all
Depends: python3, python3-pyqt6, flatpak
Maintainer: $MAINTAINER
Description: $DESCRIPTION
EOF

# 5. Paketi derle
dpkg-deb --build $BUILD_DIR ${APP_NAME}_${VERSION}_all.deb

echo "------------------------------------------"
echo "İşlem Tamam! ${APP_NAME}_${VERSION}_all.deb dosyası oluşturuldu."