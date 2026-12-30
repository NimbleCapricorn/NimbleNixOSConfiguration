{ pkgs, ... }: {
  # Default toolchains for quick work. Projects that need specific versions
  # should pin them in their own dev shell, which takes precedence on PATH.
  home.packages = with pkgs; [
    # Rust
    rustc
    cargo
    clippy
    rustfmt
    gcc # rustc calls `cc` to link

    # TypeScript
    nodejs # includes npm and npx
    typescript
  ];

  # Also sets PNPM_HOME, so `pnpm add -g` has a writable location on PATH
  programs.pnpm.enable = true;

  # Binaries from `cargo install`
  home.sessionPath = [ "$HOME/.cargo/bin" ];
}
