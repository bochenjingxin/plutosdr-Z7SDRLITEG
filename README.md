<div align="center">

**成都博宸精芯电子科技有限公司**　|　Chengdu Bochen Jingxin Electronic Technology Co., Ltd.

官网 / Website：[bochenjingxin.com](https://bochenjingxin.com)

# Z7SDRLITEG 软件无线电开发板
# Z7SDRLITEG Software-Defined Radio Development Board

**V0.34B 固件移植工程（基于 ADI PlutoSDR v0.34 / ZedBoard + FMCOMMS3 2R2T）**
**V0.34B Firmware Port (based on ADI PlutoSDR v0.34 / ZedBoard + FMCOMMS3 2R2T)**

Zynq-7020 + AD9361 / AD9363　·　2T2R 双收双发 / Dual RX & Dual TX　·　70 MHz–6 GHz　·　千兆以太网 + SD 启动 / Gigabit Ethernet + SD Boot

</div>

---

## 一、产品简介 / 1. Product Overview

Z7SDRLITEG 是一款面向软件无线电教学、算法验证与产品预研的紧凑型 2T2R 射频开发板。板卡以 Xilinx **XC7Z020-2CLG484I** 为核心（PS 双核 Cortex-A9 + PL 85K 逻辑单元），射频端采用 ADI **AD9361BBCZ**（可选引脚兼容的 AD9363 / 国产 9361），覆盖 70 MHz–6 GHz，支持 200 kHz–56 MHz 瞬时带宽；四路 SMA（TX1A / RX1A / RX2A / TX2A）独立引出，可直接开展双通道收发、相位相干与多板同步实验。

Z7SDRLITEG is a compact 2T2R RF development board for SDR teaching, algorithm validation and product pre-research. It is built around the Xilinx **XC7Z020-2CLG484I** (dual-core Cortex-A9 PS + 85K logic cells PL) and the ADI **AD9361BBCZ** transceiver (pin-compatible AD9363 or domestic 9361 optional), covering 70 MHz–6 GHz with 200 kHz–56 MHz instantaneous bandwidth. Four independent SMA ports (TX1A / RX1A / RX2A / TX2A) allow dual-channel TX/RX, phase-coherent and multi-board synchronization experiments.

板上同时集成 256 MB DDR3、32 MB QSPI Flash、TF 卡槽、千兆以太网、FT2232HQ JTAG/UART 二合一调试口、MAX-M10S GPS 授时模块、40 MHz / 0.5 ppm VC-TCXO（可由 DAC 压控、可由 GPS PPS 驯服）以及 60 pin 扩展接口，整机铝合金外壳，开箱即可运行 PlutoSDR 生态软件（GNU Radio、MATLAB/Simulink、libiio、Python 等）。

The board also integrates 256 MB DDR3, 32 MB QSPI flash, a TF card slot, Gigabit Ethernet, an FT2232HQ JTAG/UART combo debug port, a MAX-M10S GPS timing module, a 40 MHz / 0.5 ppm VC-TCXO (DAC-tunable, GPS PPS-disciplinable) and a 60-pin expansion header. With its aluminum enclosure it runs the PlutoSDR software ecosystem (GNU Radio, MATLAB/Simulink, libiio, Python, etc.) out of the box.

<div align="center">
<img src="docs/assets/case_angle.jpg" width="640" alt="Z7SDRLITEG 整机外观 / Enclosure">
</div>

## 二、主要技术规格 / 2. Key Specifications

| 项目 / Item | 规格 / Specification |
|---|---|
| 主芯片 / Main SoC | Xilinx XC7Z020-2CLG484I，-2 速度等级，工业级 / -2 speed grade, industrial（PS + PL 单芯片 / single chip） |
| 处理器 / Processor | 双核 ARM Cortex-A9，766 MHz，256 KB L2，NEON / FPU / Dual-core ARM Cortex-A9, 766 MHz, 256 KB L2, NEON / FPU |
| 逻辑资源 / Logic resources | 85 000 LC / 53 200 LUT / 106 400 FF / 220 DSP48E1 / 4.9 Mb BRAM |
| DDR3 | 256 MB，32 位，1066 Mbps（2 × MT41K64M16TW-107 IT 工业级 / industrial） |
| QSPI Flash | 32 MB，W25Q256JVEIQ，Quad SPI（PS MIO1～MIO6） |
| SD 卡 / SD card | TF 卡槽 ×1，经 TXS02612 电平转换，接 PS SD0（MIO40～MIO45）/ 1 × TF slot via TXS02612 level shifter, PS SD0 |
| 以太网 / Ethernet | 10/100/1000 Mbps，RTL8211E-VL + HR911130A（RGMII，PS GEM0） |
| 调试接口 / Debug | Type-C ×1：FT2232HQ（A = JTAG，B = UART1），仅调试、不供电 / debug only, no power |
| 射频收发 / RF transceiver | AD9361BBCZ：2T2R，70 MHz–6 GHz，200 kHz–56 MHz；可选 / optional AD9363BBCZ：325 MHz–3.8 GHz，带宽 / BW ≤20 MHz |
| 射频接口 / RF ports | SMA ×4：TX1A / RX1A / RX2A / TX2A，50 Ω，TCM1-63AX+ 巴伦 / balun ×4 |
| 参考时钟 / Reference clock | 板载 / On-board 40 MHz VC-TCXO / 0.5 ppm，DAC7311 压控 / DAC controlled；IPEX1 外部参考输入 / external reference input，CLK_SEL 代码切换 / software selectable |
| 授时与同步 / Timing & sync | MAX-M10S GPS（PPS / UART / I2C，天线 / antenna IPEX3）；IPEX2 SYNC_CLK 板间同步 / board-to-board sync |
| 扩展接口 / Expansion | 60 pin BTB（J8），40 路 PL IO / 40 PL IOs，4 对可作 / 4 pairs usable as LVDS_25；Bank35 默认 / default 2.5 V |
| 供电 / 功耗 Power | DC 5–15 V（推荐 / recommended 9–12 V，≥2 A）；典型 / typical 3–6 W |
| 工作温度 / Temperature | 器件工业级 / Industrial devices -40～+85 ℃ |

<div align="center">
<img src="docs/assets/board_angle.jpg" width="620" alt="Z7SDRLITEG 主板 / Main board">
</div>

## 三、系统框图与外观 / 3. System Diagram and Appearance

<div align="center">
<img src="docs/assets/system_block.png" width="700" alt="系统框图 / System block diagram">
</div>

<div align="center">
<img src="docs/assets/board_front.jpg" width="560" alt="主板正面 / Board top view">
<img src="docs/assets/case_front.jpg" width="470" alt="接口侧 / Interface side">
</div>

## 四、软件与例程界面 / 4. Software and Example GUIs

<div align="center">
<p align="center">
  <img src="docs/assets/software/app_ui.jpg" width="47%" alt="上位机 / Host application">
  <img src="docs/assets/software/examples.jpg" width="47%" alt="例程 / Examples">
</p>
<p align="center">
  <img src="docs/assets/software/gnuradio.png" width="47%" alt="GNU Radio">
  <img src="docs/assets/software/matlab.png" width="47%" alt="MATLAB Simulink">
</p>
</div>

左上：配套自研上位机（射频信号源 / FM 发射机，频谱、瀑布图与 I/Q 波形实时显示）；右上：AM / FM / ASK / FSK / QPSK 五种调制解调例程（FPGA 工程 + SDK 裸机 C 代码）；左下：GNU Radio Companion 通过 FMCOMMS2/3 Source / Sink 直连板卡；右下：MATLAB Simulink 通过 ADALM-PLUTO 硬件支持包收发。

Top left: in-house host application (RF signal generator / FM transmitter with real-time spectrum, waterfall and I/Q views). Top right: five modulation examples (AM / FM / ASK / FSK / QPSK) with FPGA projects and SDK bare-metal C code. Bottom left: GNU Radio Companion connected through the FMCOMMS2/3 Source / Sink blocks. Bottom right: MATLAB Simulink TX/RX via the ADALM-PLUTO hardware support package.

## 五、V0.34B 固件移植工程 / 5. V0.34B Firmware Port

本仓库是 Z7SDRLITEG 随板 2R2T 固件的**源码移植工程**，把 ADI 官方 **plutosdr-fw v0.34**（tag `v0.34`，commit `cbe7306`）移植到本板硬件（XC7Z020-2CLG484I + AD9361/AD9363 2R2T + 千兆以太网 + SD 启动），版本号记为 **V0.34B**。

This repository is the **source port** of the Z7SDRLITEG 2R2T firmware. It ports ADI's **plutosdr-fw v0.34** (tag `v0.34`, commit `cbe7306`) to this board (XC7Z020-2CLG484I + AD9361/AD9363 2R2T + Gigabit Ethernet + SD boot) and is versioned **V0.34B**.

与官方 v0.34 相比，V0.34B 的**源码改动只有 10 个文件**，其余全部沿用官方 v0.34 及其子模块：

Compared with upstream v0.34, V0.34B **modifies only 10 files**; everything else is inherited from upstream v0.34 and its submodules:

| 序号 / No. | 文件 / File | 所属 / Layer | 改动内容 / Change |
|---|---|---|---|
| 1 | `hdl/projects/pluto/system_project.tcl` | HDL | 器件由 / device xc7z010clg225-1 → xc7z020clg484-2 |
| 2 | `hdl/projects/pluto/system_bd.tcl` | HDL | PS7 封装 / package clg484、Bank0 3.3 V、UART1 → MIO48/49、使能 / enable SD0 + ENET0、DDR 32 位 / 32-bit |
| 3 | `hdl/projects/pluto/system_constr.xdc` | HDL | 引脚约束按 CLG484 重写（LVCMOS25），新增时钟/DAC/使能类引脚 / pin constraints rewritten for CLG484, clock/DAC/enable pins added |
| 4 | `hdl/projects/pluto/system_top.v` | HDL | 32 位 DDR 端口、新增 / 32-bit DDR ports, new clk/rst_n/DAC7311 三线 / three DAC lines，内嵌 DAC SPI 状态机 / embedded DAC SPI FSM |
| 5 | `linux/arch/arm/boot/dts/zynq-pluto-sdr.dtsi` | Linux | 兼容串改绑 / rebind `adi,ad9361`（放开 / unlocks 70 MHz–6 GHz）、新增 / add GEM0 千兆网 / GbE、2R2T 使能 / enable、DDS 兼容串修正 / DDS compatible string fix、串口切换 / UART switch |
| 6 | `linux/arch/arm/configs/zynq_pluto_defconfig` | Linux | 使能 / enable CONFIG_MACB、CONFIG_REALTEK_PHY |
| 7 | `u-boot-xlnx/configs/zynq_pluto_defconfig` | U-Boot | 使能 / enable CONFIG_CMD_MMC、CONFIG_ZYNQ_SDHCI |
| 8 | `u-boot-xlnx/arch/arm/dts/zynq-pluto-sdr.dts` | U-Boot | 使能 / enable sdhci0（SD 启动 / SD boot） |
| 9 | `u-boot-xlnx/include/configs/zynq-common.h` | U-Boot | 新增 / add sdboot 环境 / environment，从 SD 卡加载 / load pluto.itb from SD |
| 10 | `Makefile` | 构建 / Build | Vivado 路径 / path、新增 / new unify / sd-card 目标 / targets |

### 5.1 移植方式与工程边界 / Port Method and Scope

本仓库**只提供增量修改**，不是可直接编译的完整固件工程。使用方式如下：

This repository **provides only the incremental modifications**; it is not a complete, directly buildable firmware tree. The workflow is:

1. 从 plutosdr 官方源码仓库下载完整的 V0.34 版本（`git clone --recursive` 后 `git checkout v0.34`，含 hdl / linux / u-boot-xlnx / buildroot 四个子模块）。
   Download the complete V0.34 source from the official plutosdr-fw repository (`git clone --recursive`, then `git checkout v0.34`, including the hdl / linux / u-boot-xlnx / buildroot submodules).
2. 用本仓库 `source/` 下的文件按相同的相对路径合并替换官方源码中的同名文件（或直接应用 `patches/plutosdr-fw-v0.34-to-V0.34B.patch`）。
   Merge and replace the same-named files in the upstream tree with the files under `source/`, keeping identical relative paths (or simply apply `patches/plutosdr-fw-v0.34-to-V0.34B.patch`).
3. 本仓库未涉及的文件一律使用官方原始 V0.34 源码，不做任何改动。最终工程 = 官方 V0.34 全量源码 + 本仓库的 10 个改动文件。
   Every file not covered by this repository remains the original upstream V0.34 source with no changes at all. The final tree is: full upstream V0.34 source + the 10 modified files in this repository.

> 请勿只下载本仓库就直接编译：缺少官方 V0.34 的其余源码与子模块时，无法完成综合与打包。
>
> Do not build from this repository alone: without the rest of the upstream V0.34 sources and submodules, synthesis and packaging cannot complete.

### 5.2 本仓库内容 / Repository Contents

    V0.34B/
    ├─ README.md                     本文件 / this file: 产品介绍 + 工程总览 / product intro + project overview
    ├─ docs/
    │  ├─ 01_V0.34B移植修改说明.md    逐文件、逐项修改说明 / per-file, per-item change log
    │  ├─ 02_开发环境与编译指南.md    环境、编译、烧写与启动 / environment, build, flash and boot
    │  ├─ 03_产品规格与配套资料.md    规格、接口、配套资料 / specs, interfaces, kit contents
    │  └─ assets/                    文档配图 / documentation images
    │     ├─ system_block.png        系统框图 / system block diagram
    │     ├─ board_*.jpg             主板白底图 / board photos on white
    │     ├─ case_*.jpg              整机外观 / enclosure photos
    │     └─ software/               上位机 / GNU Radio / MATLAB 界面截图 / GUI screenshots
    ├─ source/                       10 个改动文件的完整源码 / full sources of the 10 changed files
    ├─ patches/
    │  └─ plutosdr-fw-v0.34-to-V0.34B.patch   可直接 / ready for git apply 的统一补丁 / unified patch
    └─ LICENSE.md                    上游许可证说明 / upstream licenses（GPL / LGPL / BSD 等 / etc.）

### 5.3 V0.34B 主要特性 / Key Features

- **2R2T 双通道收发 / Dual-channel 2R2T**：HDL 的 axi_ad9361 为 `MODE_1R1T = 0`，设备树开启 `adi,2rx-2tx-mode-enable`，并修正 DDS 兼容串，使 TX2 / RX2 通道正常注册（官方 v0.34 默认只有第一通道）。HDL sets `MODE_1R1T = 0`, the device tree enables `adi,2rx-2tx-mode-enable` and the DDS compatible string is fixed so TX2 / RX2 register correctly (upstream v0.34 exposes only channel 1 by default).
- **千兆以太网 / Gigabit Ethernet**：PS GEM0（MIO16～27，MDIO MIO52/53，PHY 复位 / reset MIO47）+ RTL8211E-VL，内核使能 MACB 与 Realtek PHY 驱动；相比 USB 2.0，2R2T 双通道可稳定获得约 10 MSPS 以上的采样吞吐。PS GEM0 + RTL8211E-VL with MACB and Realtek PHY drivers enabled; compared with USB 2.0, dual-channel 2R2T sustains above ~10 MSPS.
- **SD 卡启动 / SD boot**：PS SD0（MIO40～MIO45）在 PS7、U-Boot defconfig、U-Boot 设备树三处同时使能，新增 `sdboot` 环境与 `make sd-card` 目标，FAT32 卡放 `BOOT.BIN` + `pluto.itb` 即可启动，便于在官方固件与 2R2T 固件之间切换。PS SD0 is enabled in PS7, U-Boot defconfig and the U-Boot device tree; new `sdboot` environment and `make sd-card` target let a FAT32 card with `BOOT.BIN` + `pluto.itb` boot directly, easing switching between stock and 2R2T firmware.
- **QSPI 一次烧写 / Single-shot QSPI programming**：新增 `make unify` 目标，把 `boot.bin`（0x0）、`uboot-env.bin`（0x100000）、`pluto.itb`（0x200000）按 Flash 实际布局拼成 `unify.bin`，与 U-Boot 的 `qspiboot` 读取地址一一对应。The new `make unify` target assembles `boot.bin` (0x0), `uboot-env.bin` (0x100000) and `pluto.itb` (0x200000) into `unify.bin`, matching the flash layout used by `qspiboot`.
- **40 MHz VC-TCXO 压控 / VC-TCXO tuning**：system_top 内嵌 DAC7311 的 16 位 SPI 状态机（`DAC_OUT` 可调），配合 GPS PPS 可做锁频；`en_vctcxo` / `en_vcc_plclk` / `clk_sel` / `en_fan` 由 PL 引出，方便后续软件扩展。system_top embeds a 16-bit DAC7311 SPI FSM (adjustable `DAC_OUT`) for GPS PPS frequency locking; `en_vctcxo` / `en_vcc_plclk` / `clk_sel` / `en_fan` are routed to the PL for future software control.
- **调试串口规范 / Debug UART**：调试口改为 UART1（MIO48/49，接 FT2232HQ 通道 B），与板卡原理图一致。The debug port uses UART1 (MIO48/49, FT2232HQ channel B), matching the board schematic.

### 5.4 快速开始 / Quick Start

详细步骤见文档 / See the docs for details.

先克隆官方 v0.34 源码并打上本仓库补丁 / Clone upstream v0.34 and apply this repository's patch:

    git clone --recursive https://github.com/analogdevicesinc/plutosdr-fw.git
    cd plutosdr-fw
    git checkout v0.34
    git submodule update --init --recursive
    git apply /path/to/V0.34B/patches/plutosdr-fw-v0.34-to-V0.34B.patch

设置环境变量后编译（Ubuntu 18.04 / Vivado 2019.1）/ Set environment variables and build:

    export CROSS_COMPILE=arm-linux-gnueabihf-
    export PATH=$PATH:/opt/Xilinx/SDK/2019.1/gnu/aarch32/lin/gcc-arm-linux-gnueabi/bin
    export VIVADO_SETTINGS=/xilinx/Vivado/2019.1/settings64.sh
    make            # 生成 build/pluto.frm、boot.bin、pluto.itb、unify.bin 等 / builds firmware images
    make sd-card    # 生成 build/sd-card/BOOT.BIN 与 pluto.itb（拷贝到 FAT32 SD 卡根目录）/ copy both to the FAT32 SD root

## 六、文档导航 / 6. Documentation

| 文档 / Document | 内容 / Contents |
|---|---|
| [01_V0.34B移植修改说明](docs/01_V0.34B移植修改说明.md) | 移植目标、10 个文件的逐项改动、引脚对照、与官方差异、验证与已知限制 / port goals, per-file changes, pin map, differences from upstream, verification and known limitations |
| [02_开发环境与编译指南](docs/02_开发环境与编译指南.md) | 主机与 Vivado / SDK 版本、工具链、依赖包、完整编译步骤、SD/QSPI/JTAG 烧写、常见问题 / host and toolchain setup, full build steps, SD/QSPI/JTAG flashing, FAQ |
| [03_产品规格与配套资料](docs/03_产品规格与配套资料.md) | 完整技术规格、接口与 MIO 分配、时钟与射频、配套文档与例程清单 / full specs, interfaces and MIO map, clock and RF, kit documents and examples |

## 七、相关上游项目 / 7. Upstream Projects

- ADI 官方组织 / ADI GitHub organization：<https://github.com/analogdevicesinc>
- PlutoSDR 固件（本工程基线 / this project's baseline）：<https://github.com/analogdevicesinc/plutosdr-fw>
- ADI HDL（Pluto 工程位于 / Pluto project lives in hdl/projects/pluto）：<https://github.com/analogdevicesinc/hdl>
- Linux 内核 / Linux kernel：<https://github.com/analogdevicesinc/linux>
- U-Boot：<https://github.com/analogdevicesinc/u-boot-xlnx>
- libiio / libad9361-iio / gr-iio：<https://github.com/analogdevicesinc/libiio>　<https://github.com/analogdevicesinc/libad9361-iio>　<https://github.com/analogdevicesinc/gr-iio>

## 八、公司信息与声明 / 8. Company and Notices

**成都博宸精芯电子科技有限公司**　/　Chengdu Bochen Jingxin Electronic Technology Co., Ltd.
官网 / Website：[bochenjingxin.com](https://bochenjingxin.com)

- 本工程的硬件平台、板级引脚约束、设备树与构建脚本改动由成都博宸精芯电子科技有限公司完成，随 Z7SDRLITEG 开发板提供。
  The hardware platform, board-level pin constraints, device tree and build-script changes were made by Chengdu Bochen Jingxin Electronic Technology Co., Ltd. and are provided with the Z7SDRLITEG board.
- 源码基线来自 Analog Devices Inc. 的开源项目 plutosdr-fw v0.34，改动文件保留原始版权声明，并遵循上游各组件许可证（GPL-2.0 / LGPL-2.1 / BSD 等），详见 [LICENSE.md](LICENSE.md)。
  The source baseline is Analog Devices Inc.'s open-source plutosdr-fw v0.34. Modified files retain their original copyright headers and follow the upstream licenses (GPL-2.0 / LGPL-2.1 / BSD, etc.); see [LICENSE.md](LICENSE.md).
- 本工程仅供具备相应开发能力的用户研究与二次开发使用。自行修改固件、更换射频器件（AD9361 / AD9363 / 国产 9361）或使用非随板固件所导致的问题，需由用户自行分析和解决。
  This project is intended for research and secondary development by users with the relevant skills. Issues caused by self-modified firmware, replaced RF devices (AD9361 / AD9363 / domestic 9361) or non-bundled firmware must be analyzed and resolved by the user.
- 文档与实物、官方最新资料存在差异时，以实物与官方仓库说明为准。
  Where differences exist between the documentation, the actual hardware or the latest official material, the hardware and the official repositories prevail.

<div align="center">
<sub>Z7SDRLITEG · V0.34B · 成都博宸精芯电子科技有限公司 / Chengdu Bochen Jingxin Electronic Technology Co., Ltd. · bochenjingxin.com</sub>
</div>
