{ ... }: {
  perSystem = { inputs', ... }: {
    packages.kiri-shell = inputs'.kiri-shell.packages.default;
  };
}
