# Maintainer: Salif Mehmed <mail@salif.eu>
# Maintainer: Bert Peters <bertptrs@archlinux.org>
# Maintainer: T.J. Townsend <blakkheim@archlinux.org>

pkgname=sudo-rs
pkgver=0.2.16
pkgrel=1
pkgdesc="A safety oriented and memory safe implementation of sudo and su"
arch=('x86_64')
url="https://github.com/trifectatechfoundation/sudo-rs"
license=('Apache-2.0 AND MIT')
#groups=()
depends=(
  glibc
  libgcc
  pam
  gettext
)
makedepends=(
  cargo
  git
)
checkdepends=(
  # Not really needed directly, but the tests assume it exists
  procps-ng
)
#optdepends=()
provides=(sudo)
#conflicts=(sudo)
#replaces=()
backup=(
  'etc/pam.d/sudo'
  'etc/pam.d/sudo-i'
  'etc/sudoers-rs'
)
#options=()
#install=
#changelog=
source=(
  "git+https://github.com/trifectatechfoundation/sudo-rs.git#tag=v${pkgver}?signed"
  "sudo.pam"
  "sudoers-rs"
)
#noextract=()
sha256sums=(
  '79625056897d7220b896e1ea33f630e0f865397dc346d24920fd2c71e99756b9'
  '7ec1c668c10e0f83d00e25f336872212fe04ce2c2563e1d661d34d28852f4649'
  'bdf16162437f3f01f93e5d79335cbd34cff3cb448ba4db6a53a8ce4e6bc6acb8'
)
#validpgpkeys=(C2E4CAC4B12225DE1C3BB1C9289D082003D01E95) # Marc Schoolderman
validpgpkeys=(48B25385D023AAED492E2F2A58E84D55B9273EC7) # Marc Schoolderman

prepare() {
  cd "$pkgname"
  cargo fetch --locked --target "$(rustc --print host-tuple)"
}

build() {
  cd "$pkgname"
  export LOCALEDIR="$srcdir/locale"
  make install-mo
  cargo build --release --frozen --features pam-login,gettext
}

check() {
  cd "$pkgname"
  cargo test --frozen --features pam-login,gettext
}

package() {
  install -Dm644 sudo.pam "$pkgdir/etc/pam.d/sudo"
  install -Dm644 sudo.pam "$pkgdir/etc/pam.d/sudo-i"
  install -Dm0440 sudoers-rs "$pkgdir/etc/sudoers-rs"
  #install -dm0750 "$pkgdir/etc/sudoers.d"
  install -d "$pkgdir/usr/share/locale"
  cp -a locale/* "$pkgdir/usr/share/locale"

  cd "$pkgname"

  install -Dm4755 target/release/sudo "$pkgdir/usr/bin/sudo-rs"
  install -Dm4755 target/release/su "$pkgdir/usr/bin/su-rs"
  install -Dm0755 target/release/visudo "$pkgdir/usr/bin/visudo-rs"

  install -Dm644 -t "$pkgdir/usr/share/licenses/$pkgname" LICENSE-*
  install -Dm644 -t "$pkgdir/usr/share/doc/$pkgname" CHANGELOG.md README.md SECURITY.md

  # Rename man pages with an -rs suffix so we don't conflict with sudo
  install -Dm0644 docs/man/su.1.man "$pkgdir/usr/share/man/man1/su-rs.1"
  install -Dm0644 docs/man/sudo.8.man "$pkgdir/usr/share/man/man8/sudo-rs.8"
  install -Dm0644 docs/man/sudoers.5.man "$pkgdir/usr/share/man/man5/sudoers-rs.5"
  install -Dm0644 docs/man/visudo.8.man "$pkgdir/usr/share/man/man8/visudo-rs.8"

  # sudoedit links for convenience
  ln -sf sudo-rs "$pkgdir/usr/bin/sudoedit-rs"
  ln -sf sudo-rs.8 "$pkgdir/usr/share/man/man8/sudoedit-rs.8"

  install -d "$pkgdir/usr/local/bin"
  ln -sf ../../bin/su-rs "$pkgdir/usr/local/bin/su"
  ln -sf ../../bin/sudo-rs "$pkgdir/usr/local/bin/sudo"
  ln -sf ../../bin/sudo-rs "$pkgdir/usr/local/bin/sudoedit"
  ln -sf ../../bin/visudo-rs "$pkgdir/usr/local/bin/visudo"
}

# vim:set ts=2 sw=2 et:
