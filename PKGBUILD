pkgname=derp-agent
pkgver=0.1.0
pkgrel=5
url='https://github.com/DerpyCrabs/DerpAgent'
pkgdesc='Native Wayland chat overlay'
arch=(x86_64 aarch64)
# No distribution license has been specified for DerpAgent itself.
license=(LicenseRef-Unknown MIT ISC Unicode-3.0)
depends=(derpecosystem systemd xdg-desktop-portal pipewire libpipewire
         wayland libxkbcommon vulkan-icd-loader dbus glibc fontconfig freetype2
         libutf8proc libunibreak fribidi libwebp libpng libjpeg-turbo lcms2
         libdeflate curl openssl zstd zlib brotli)
makedepends=(clang pkgconf pixman harfbuzz derpecosystem-panel-worker)
options=('!lto' '!debug' '!strip')

prepare() {
  mkdir -p "$srcdir/DerpAgent"
  ln -sfnT "$(realpath -e "${DERPL_SDK:-$startdir/sdk}")" "$srcdir/DerpAgent/sdk"
  ln -sfnT "$(realpath -e "${DERP_UI:-$startdir/ui}")" "$srcdir/DerpAgent/ui"
  cp "$startdir"/*.derp "$startdir"/{derp.toml,build.sh} "$srcdir/DerpAgent/"
}

build() {
  cd "$srcdir/DerpAgent"
  bash build.sh --release
}

check() {
  cd "$srcdir/DerpAgent"
  sdk/bin/derp test .
  local libs
  libs=$(ldd build/derp-agent)
  if grep -Eq 'not found|lib(gtk|glib-2\.0|cairo)' <<< "$libs"; then
    error 'Missing or unexpected library in the DerpAgent runtime'
    return 1
  fi
}

package() {
  local dest="$pkgdir/usr/lib/$pkgname" licenses="$pkgdir/usr/share/licenses/$pkgname"
  cd "$srcdir/DerpAgent"
  install -Dm755 build/derp-agent "$dest/derp-agent"
  # Keep the GLib-free HarfBuzz private to this executable's $ORIGIN.
  install -m755 build/libharfbuzz.so.0 "$dest/libharfbuzz.so.0"
  install -d "$pkgdir/usr/bin" "$pkgdir/usr/lib/systemd/user"
  ln -s ../lib/derp-agent/derp-agent "$pkgdir/usr/bin/derp-agent"
  install -m644 "$startdir/derp-agent.service" "$pkgdir/usr/lib/systemd/user/derp-agent.service"

  install -Dm644 "$startdir/LICENSE-Lucide" "$licenses/Lucide"
  install -m644 ui/LICENSE "$licenses/DerpEcosystem-UI"
  install -m644 sdk/libs/rune/LICENSE-Anomaly "$licenses/Rune-Anomaly"
  install -m644 sdk/libs/unicode/LICENSE-UNICODE.txt "$licenses/Unicode"
  install -m644 /usr/share/licenses/harfbuzz/COPYING "$licenses/HarfBuzz"
}
