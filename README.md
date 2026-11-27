<div align="center">

<img src="docs/assets/logo.png" width="300" alt="成都博宸精芯电子科技有限公司">

**成都博宸精芯电子科技有限公司**　|　官网：[bochenjingxin.com](https://bochenjingxin.com)

# Z7SDRLITEG 软件无线电开发板

**V0.34B 固件移植工程（基于 ADI PlutoSDR v0.34 / ZedBoard + FMCOMMS3 2R2T）**

Zynq-7020 + AD9361 / AD9363　·　2T2R 双收双发　·　70 MHz–6 GHz　·　千兆以太网 + SD 启动

</div>

---

## 一、产品简介

Z7SDRLITEG 是一款面向软件无线电教学、算法验证与产品预研的紧凑型 2T2R 射频开发板。板卡以 Xilinx **XC7Z020-2CLG484I** 为核心（PS 双核 Cortex-A9 + PL 85K 逻辑单元），射频端采用 ADI **AD9361BBCZ**（可选引脚兼容的 AD9363 / 国产 9361），覆盖 70 MHz–6 GHz，支持 200 kHz–56 MHz 瞬时带宽；四路 SMA（TX1A / RX1A / RX2A / TX2A）独立引出，可直接开展双通道收发、相位相干与多板同步实验。

板上同时集成 256 MB DDR3、32 MB QSPI Flash、TF 卡槽、千兆以太网、FT2232HQ JTAG/UART 二合一调试口、MAX-M10S GPS 授时模块、40 MHz / 0.5 ppm VC-TCXO（可由 DAC 压控、可由 GPS PPS 驯服）以及 60 pin 扩展接口，整机铝合金外壳，开箱即可运行 PlutoSDR 生态软件（GNU Radio、MATLAB/Simulink、libiio、Python 等）。

<div align="center">
<img src="docs/assets/case_angle.jpg" width="640" alt="Z7SDRLITEG 整机外观">
</div>

## 二、主要技术规格

| 项目 | 规格 |
|---|---|
| 主芯片 | Xilinx XC7Z020-2CLG484I，-2 速度等级，工业级（PS + PL 单芯片） |
| 处理器 | 双核 ARM Cortex-A9，766 MHz，256 KB L2，NEON / FPU |
| 逻辑资源 | 85 000 LC / 53 200 LUT / 106 400 FF / 220 DSP48E1 / 4.9 Mb BRAM |
| DDR3 | 256 MB，32 位，1066 Mbps（2 × MT41K64M16TW-107 IT 工业级） |
| QSPI Flash | 32 MB，W25Q256JVEIQ，Quad SPI（PS MIO1～MIO6） |
| SD 卡 | TF 卡槽 ×1，经 TXS02612 电平转换，接 PS SD0（MIO40～MIO45） |
| 以太网 | 10/100/1000 Mbps，RTL8211E-VL + HR911130A（RGMII，PS GEM0） |
| 调试接口 | Type-C ×1：FT2232HQ（A = JTAG，B = UART1），仅调试、不供电 |
| 射频收发 | AD9361BBCZ：2T2R，70 MHz–6 GHz，200 kHz–56 MHz；可选 AD9363BBCZ：325 MHz–3.8 GHz，带宽 ≤20 MHz |
| 射频接口 | SMA ×4：TX1A / RX1A / RX2A / TX2A，50 Ω，TCM1-63AX+ 巴伦 ×4 |
| 参考时钟 | 板载 40 MHz VC-TCXO / 0.5 ppm，DAC7311 压控；IPEX1 外部参考输入，CLK_SEL 代码切换 |
| 授时与同步 | MAX-M10S GPS（PPS / UART / I2C，天线 IPEX3）；IPEX2 SYNC_CLK 板间同步 |
| 扩展接口 | 60 pin BTB（J8），40 路 PL IO，4 对可作 LVDS_25；Bank35 默认 2.5 V |
| 供电 / 功耗 | DC 5–15 V（推荐 9–12 V，≥2 A）；典型功耗 3–6 W |
| 工作温度 | 器件工业级 -40～+85 ℃ |

<div align="center">
<img src="docs/assets/board_angle.jpg" width="620" alt="Z7SDRLITEG 主板">
</div>

整板功能位置标注（射频、时钟、存储、调试与扩展接口）：

<div align="center">
<img src="docs/assets/function_map.jpg" width="640" alt="整板功能标注">
</div>

## 三、产品图集

<div align="center">
<p align="center">
  <img src="docs/assets/products/main_01.jpg" width="47%">
  <img src="docs/assets/products/main_02.jpg" width="47%">
</p>
<p align="center">
  <img src="docs/assets/products/main_03.jpg" width="47%">
  <img src="docs/assets/products/main_04.jpg" width="47%">
</p>
<p align="center">
  <img src="docs/assets/products/main_05.jpg" width="47%">
</p>
<img src="docs/assets/products/banner.jpg" width="94%" alt="Z7SDRLITEG 2T2R 软件无线电开发板">
</div>

## 四、软件与例程界面

<div align="center">
<p align="center">
  <img src="docs/assets/software/app_ui.jpg" width="47%">
  <img src="docs/assets/software/examples.jpg" width="47%">
</p>
<p align="center">
  <img src="docs/assets/software/gnuradio.png" width="47%">
  <img src="docs/assets/software/matlab.png" width="47%">
</p>
</div>

左上：配套自研上位机（射频信号源 / FM 发射机，频谱、瀑布图与 I/Q 波形实时显示）；右上：AM / FM / ASK / FSK / QPSK 五种调制解调例程（FPGA 工程 + SDK 裸机 C 代码）；左下：GNU Radio Companion 通过 FMCOMMS2/3 Source / Sink 直连板卡；右下：MATLAB Simulink 通过 ADALM-PLUTO 硬件支持包收发。

## 五、V0.34B 固件移植工程

本仓库是 Z7SDRLITEG 随板 2R2T 固件的**源码移植工程**，把 ADI 官方 **plutosdr-fw v0.34**（tag `v0.34`，commit `cbe7306`）移植到本板硬件（XC7Z020-2CLG484I + AD9361/AD9363 2R2T + 千兆以太网 + SD 启动），版本号记为 **V0.34B**。

与官方 v0.34 相比，V0.34B 的**源码改动只有 10 个文件**，其余全部沿用官方 v0.34 及其子模块：

| 序号 | 文件 | 所属 | 改动内容 |
|---|---|---|---|
| 1 | `hdl/projects/pluto/system_project.tcl` | HDL | 器件由 xc7z010clg225-1 改为 xc7z020clg484-2 |
| 2 | `hdl/projects/pluto/system_bd.tcl` | HDL | PS7 封装 clg484、Bank0 3.3 V、UART1 改 MIO48/49、使能 SD0 与 ENET0、DDR 改 32 位 |
| 3 | `hdl/projects/pluto/system_constr.xdc` | HDL | 引脚约束按 CLG484 重写（LVCMOS25），新增时钟/DAC/使能类引脚 |
| 4 | `hdl/projects/pluto/system_top.v` | HDL | 32 位 DDR 端口、新增 clk/rst_n/DAC7311 三线，内嵌 DAC SPI 状态机 |
| 5 | `linux/arch/arm/boot/dts/zynq-pluto-sdr.dtsi` | Linux | 新增 GEM0 千兆网、2R2T 使能、DDS 兼容串修正、串口切换 |
| 6 | `linux/arch/arm/configs/zynq_pluto_defconfig` | Linux | 使能 CONFIG_MACB、CONFIG_REALTEK_PHY |
| 7 | `u-boot-xlnx/configs/zynq_pluto_defconfig` | U-Boot | 使能 CONFIG_CMD_MMC、CONFIG_ZYNQ_SDHCI |
| 8 | `u-boot-xlnx/arch/arm/dts/zynq-pluto-sdr.dts` | U-Boot | 使能 sdhci0（SD 启动） |
| 9 | `u-boot-xlnx/include/configs/zynq-common.h` | U-Boot | 新增 sdboot 环境，从 SD 卡加载 pluto.itb |
| 10 | `Makefile` | 构建 | Vivado 路径、新增 unify / sd-card 目标 |

### 5.1 本仓库内容

    V0.34B/
    ├─ README.md                     本文件：产品介绍 + 工程总览
    ├─ docs/
    │  ├─ 01_V0.34B移植修改说明.md    逐文件、逐项修改说明（含原因与验证方法）
    │  ├─ 02_开发环境与编译指南.md    Vivado / 交叉工具链 / 编译步骤 / 烧写启动
    │  ├─ 03_产品规格与配套资料.md    完整技术规格、接口定义、配套资料与例程
    │  └─ assets/                    产品图片、系统框图等文档配图
    │     ├─ products/               产品主图与宣传图
    │     └─ software/               上位机、GNU Radio、MATLAB 界面截图
    ├─ source/                       10 个改动文件的完整源码（保持官方目录结构）
    ├─ patches/
    │  └─ plutosdr-fw-v0.34-to-V0.34B.patch   可直接 git apply 的统一补丁
    └─ LICENSE.md                    上游许可证说明（GPL / LGPL / BSD 等）

### 5.2 V0.34B 主要特性

- **2R2T 双通道收发**：HDL 的 axi_ad9361 为 `MODE_1R1T = 0`，设备树开启 `adi,2rx-2tx-mode-enable`，并修正 DDS 兼容串，使 TX2 / RX2 通道正常注册（官方 v0.34 默认只有第一通道）。
- **千兆以太网**：PS GEM0（MIO16～27，MDIO MIO52/53，PHY 复位 MIO47）+ RTL8211E-VL，内核使能 MACB 与 Realtek PHY 驱动；相比 USB 2.0，2R2T 双通道可稳定获得约 10 MSPS 以上的采样吞吐。
- **SD 卡启动**：PS SD0（MIO40～MIO45）在 PS7、U-Boot defconfig、U-Boot 设备树三处同时使能，新增 `sdboot` 环境与 `make sd-card` 目标，FAT32 卡放 `BOOT.BIN` + `pluto.itb` 即可启动，便于在官方固件与 2R2T 固件之间切换。
- **QSPI 一次烧写**：新增 `make unify` 目标，把 `boot.bin`（0x0）、`uboot-env.bin`（0x100000）、`pluto.itb`（0x200000）按 Flash 实际布局拼成 `unify.bin`，与 U-Boot 的 `qspiboot` 读取地址一一对应。
- **40 MHz VC-TCXO 压控**：system_top 内嵌 DAC7311 的 16 位 SPI 状态机（DAC_OUT 可调），配合 GPS PPS 可做锁频；`en_vctcxo` / `en_vcc_plclk` / `clk_sel` / `en_fan` 由 PL 引出，方便后续软件扩展。
- **调试串口规范**：调试口改为 UART1（MIO48/49，接 FT2232HQ 通道 B），与板卡原理图一致。

### 5.3 快速开始（详细步骤见文档）

先克隆官方 v0.34 源码并打上本仓库补丁：

    git clone --recursive https://github.com/analogdevicesinc/plutosdr-fw.git
    cd plutosdr-fw
    git checkout v0.34
    git submodule update --init --recursive
    git apply /path/to/V0.34B/patches/plutosdr-fw-v0.34-to-V0.34B.patch

设置环境变量后编译（Ubuntu 18.04 / Vivado 2019.1）：

    export CROSS_COMPILE=arm-linux-gnueabihf-
    export PATH=$PATH:/opt/Xilinx/SDK/2019.1/gnu/aarch32/lin/gcc-arm-linux-gnueabi/bin
    export VIVADO_SETTINGS=/xilinx/Vivado/2019.1/settings64.sh
    make            # 生成 build/pluto.frm、boot.bin、pluto.itb、unify.bin 等
    make sd-card    # 生成 build/sd-card/BOOT.BIN 与 pluto.itb（拷贝到 FAT32 SD 卡根目录）

## 六、文档导航

| 文档 | 内容 |
|---|---|
| [01_V0.34B移植修改说明](docs/01_V0.34B移植修改说明.md) | 移植目标、10 个文件的逐项改动、引脚对照、与官方差异、验证与已知限制 |
| [02_开发环境与编译指南](docs/02_开发环境与编译指南.md) | 主机与 Vivado / SDK 版本、工具链、依赖包、完整编译步骤、SD/QSPI/JTAG 烧写、常见问题 |
| [03_产品规格与配套资料](docs/03_产品规格与配套资料.md) | 完整技术规格、接口与 MIO 分配、时钟与射频、配套文档与例程清单 |

## 七、相关上游项目

- ADI 官方组织：<https://github.com/analogdevicesinc>
- PlutoSDR 固件（本工程基线）：<https://github.com/analogdevicesinc/plutosdr-fw>
- ADI HDL（Pluto 工程位于 hdl/projects/pluto）：<https://github.com/analogdevicesinc/hdl>
- Linux 内核：<https://github.com/analogdevicesinc/linux>
- U-Boot：<https://github.com/analogdevicesinc/u-boot-xlnx>
- libiio / libad9361-iio / gr-iio：<https://github.com/analogdevicesinc/libiio>　<https://github.com/analogdevicesinc/libad9361-iio>　<https://github.com/analogdevicesinc/gr-iio>

## 八、公司信息与声明

**成都博宸精芯电子科技有限公司**　官网：[bochenjingxin.com](https://bochenjingxin.com)

- 本工程的硬件平台、板级引脚约束、设备树与构建脚本改动由成都博宸精芯电子科技有限公司完成，随 Z7SDRLITEG 开发板提供。
- 源码基线来自 Analog Devices Inc. 的开源项目 plutosdr-fw v0.34，改动文件保留原始版权声明，并遵循上游各组件许可证（GPL-2.0 / LGPL-2.1 / BSD 等），详见 [LICENSE.md](LICENSE.md)。
- 本工程仅供具备相应开发能力的用户研究与二次开发使用。自行修改固件、更换射频器件（AD9361 / AD9363 / 国产 9361）或使用非随板固件所导致的问题，需由用户自行分析和解决。
- 文档与实物、官方最新资料存在差异时，以实物与官方仓库说明为准。

<div align="center">
<sub>Z7SDRLITEG · V0.34B · 成都博宸精芯电子科技有限公司 · bochenjingxin.com</sub>
</div>
