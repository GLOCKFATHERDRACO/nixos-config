{
  hardware.cpu.amd.updateMicrocode = true;

  boot.initrd.availableKernelModules = ["usb_storage"];

  hardware.graphics.enable = true;
  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];
  boot.kernelParams = ["amd_pstate=active"];
}
