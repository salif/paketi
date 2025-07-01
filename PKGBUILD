# Maintainer: Bert Peters <bertptrs@archlinux.org>
# Maintainer: T.J. Townsend <blakkheim@archlinux.org>

pkgname=sudo-rs
pkgver=0.2.7
pkgrel=1
pkgdesc="A memory-safe implementation of sudo and su"
arch=('x86_64')
url="https://github.com/trifectatechfoundation/sudo-rs"
license=('Apache-2.0 AND MIT')
depends=(
  gcc-libs
  glibc
  pam
)
makedepends=(
  cargo
  git
  pandoc
)
checkdepends=(
  # Not really needed directly, but the tests assume it exists
  procps-ng
)
optdepends=(
  "sudo: default configuration files"
)
source=(git+https://github.com/trifectatechfoundation/sudo-rs.git#tag=v${pkgver}?signed)
sha256sums=('bc2c158f95af7b8711b071c07846f9289c10cdd41db2d0abece555ca657da546')
validpgpkeys=(C2E4CAC4B12225DE1C3BB1C9289D082003D01E95) # Marc Schoolderman

prepare() {
  cd "$pkgname"
  cargo fetch --locked --target "$(rustc -vV | sed -n 's/host: //p')"
}

build() {
  local man_file out_dir target_file section

  cd "$pkgname"
  cargo build --release --frozen

  # Upstream uses a docker container to build man pages.
  # This is roughly what it tries to do.
  out_dir=target/docs/man
  mkdir --parents --verbose "$out_dir"
  for man_file in docs/man/*.md; do
    target_file="$out_dir/$(basename "$man_file" .md)"
    pandoc --standalone --to man "$man_file" -o "$target_file"
  done

  # Rename manpages with an -rs suffix so we don't conflict with sudo
  for man_file in "$out_dir/"*.{1,5,8}; do
    mv --verbose "$man_file" "${man_file%%.*}-rs.${man_file#*.}"
  done
}

check() {
  cd "$pkgname"
  cargo test --frozen
}

package() {
  local section

  cd "$pkgname"

  install -vDm4755 target/release/sudo "$pkgdir/usr/bin/sudo-rs"
  install -vDm4755 target/release/su "$pkgdir/usr/bin/su-rs"
  install -vDm0755 target/release/visudo "$pkgdir/usr/bin/visudo-rs"

  install -vDm644 -t "$pkgdir/usr/share/licenses/$pkgname" LICENSE-*
  install -vDm644 -t "$pkgdir/usr/share/doc/$pkgname" CHANGELOG.md README.md SECURITY.md

  for section in 1 5 8; do
    install -vDm644 -t "$pkgdir/usr/share/man/man$section" target/docs/man/*.$section
  done
}

# vim:set ts=2 sw=2 et:
