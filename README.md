# OSS CAD EDA toolchain

This project builds a docker image for OSS-CAD Suite (Yosys) FPGA based projects.

It includes the following tools:

| Tool | Purpose |
| ---- | ------- |
| Ubuntu 22.04 LTS core | OS Version specified by Gowin |
| Build Tools | C/C++ x86 native compiler and tools, make etc |
| OSS-CAD suite | The Open Source CAT toolchain |
| slang plugin | slang support for yosys|
| CMake | Needed to build slang|
| verible | SystemVerilog code formatting (not used as LSP) |
| xPack GCC riscv64 | GCC cross compiler for the pivorv32 soft-core|

#### Building The Image

Run ```./build.sh``` to build the image.  

If you get a 404 error from any downloads then likely the target filename (usually release version number) has changed.  Check for an updated release.

#### DevContainer
There is a devcontainer.json file in the repo for use with VS Code, see the VS Code online help for details of how to use this.  The devcontainer will ensure all the correct tools and extensions are available for the project and installs an OS which is usable by the Gowin EDA tools.
