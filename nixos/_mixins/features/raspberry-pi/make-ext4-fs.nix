# Wrap make-ext4-fs.nix from nixpkgs to create the root filesystem without copying extended attributes.
# fakeroot 1.38 breaks copying the extended attributes when the build directory has SELinux labels:
# mkfs.ext4: No data available while populating file system
# The SELinux labels of the build host don't belong in the image anyway.
{ pkgs, lib, ... }@args:
let
  image = pkgs.callPackage (pkgs.path + "/nixos/lib/make-ext4-fs.nix") (
    builtins.removeAttrs args [
      "pkgs"
      "lib"
    ]
  );
  command = "fakeroot mkfs.ext4 ";
in
image.overrideAttrs (prevAttrs: {
  buildCommand =
    assert lib.assertMsg (lib.hasInfix command prevAttrs.buildCommand)
      "make-ext4-fs.nix no longer runs '${command}', update the wrapper in nixos/_mixins/features/raspberry-pi.";
    builtins.replaceStrings [ command ] [ "${command}-E no_copy_xattrs " ] prevAttrs.buildCommand;
})
