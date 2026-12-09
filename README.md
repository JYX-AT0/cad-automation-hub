# CAD Automation Hub

面向 AI Coding Agent（Claude Code、Cursor、Codex、Antigravity 等）的 **二维 CAD（AutoCAD / 国产 CAD / 无头 DXF·DWG）自动化工具集与技能库**，整合了生产级 MCP Server、证据驱动制图验收 Skill、AutoCAD .NET 白名单插件与开箱即用的环境部署脚本。

> 如需 **SolidWorks 三维建模、装配与工程图自动化**，请参见姊妹仓库：[solidworks-automation-hub](https://github.com/JYX-AT0/solidworks-automation-hub)。

---

## 核心特性

- **双引擎与跨软件支持**：
  - `Autocad-MCP-Pro` 支持 **Windows AutoCAD COM** 与 **无头 `ezdxf` 引擎**，在未安装 AutoCAD 的环境下也能完成二维绘图、PNG 渲染与 PDF 导出。
  - `multiCAD-mcp` 支持 **AutoCAD、中望 CAD（ZWCAD）、浩辰 CAD（GstarCAD）、BricsCAD** 等多款国产与主流二维 CAD。
- **上下文（Token）友好**：支持 `DISCOVERY_MODE=search` 动态工具检索与轻量聚合工具模式，大幅降低 Agent 初始上下文占用。
- **证据驱动与工程规范**：内置 `OmniCAD-Skill`（OmniGB 国标图幅 + OQA 几何验收门禁）与 `autocad-automation-skill`（AutoCAD 2024 C# .NET 白名单回归 + DXF 清单核查）。
- **独立环境隔离**：各 MCP 服务端保留原生 `pyproject.toml` / `uv.lock`，配合一键部署脚本按需重建干净的 `.venv`。

---

## 目录结构

```text
cad-automation-hub/
├── README.md                                  # 项目总览、选型指南与快速开始
├── 01_Agent技能_Skills/                       # 【AI 技能层】二维自动制图、OQA 验收与 .NET 插件
│   ├── 说明.md                                # Skill 定位、亮点与入口说明
│   ├── OmniCAD-Skill/                         # 证据驱动 DXF/DWG 绘图、OmniGB 国标与 OQA 验收
│   └── autocad-automation-skill/              # AutoCAD COM / 2024 C# .NET / DXF 无头审查技能
├── 02_MCP服务端_MCP_Servers/                  # 【执行服务层】供 AI 客户端接入的 MCP Server
│   ├── 说明.md                                # MCP 引擎差异、Token 优化与选型对比
│   ├── Autocad-MCP-Pro/                       # 双引擎（AutoCAD COM + ezdxf）247 工具全能 MCP
│   └── multiCAD-mcp/                          # 兼容 AutoCAD/中望/浩辰/BricsCAD 的 7 工具轻量 MCP
└── 03_配置模板与快速部署_Setup_And_Configs/   # 【部署与配置层】客户端接入配置与一键建环境脚本
    ├── 说明.md                                # 独立虚拟环境构建命令与 MCP 客户端配置模板
    └── 一键部署Autocad-MCP.bat                # 一键为 Autocad-MCP-Pro 创建 .venv 并校验依赖
```

---

## 选型对照表

| 使用场景 | 推荐组件 | 说明 |
| --- | --- | --- |
| **全功能 AutoCAD 自动化（机械 / 建筑 / P&ID / 工程量统计）** | `02_MCP服务端_MCP_Servers/Autocad-MCP-Pro` | 247 个注册工具；无 AutoCAD 时可自动切换 `ezdxf` 无头出 DXF/PDF |
| **驱动中望 CAD（ZWCAD）/ 浩辰 CAD（GstarCAD）/ BricsCAD 或控制 Token 开销** | `02_MCP服务端_MCP_Servers/multiCAD-mcp` | 7 个聚合工具调度 56 个 CAD 命令，附带 FastAPI Web 控制面板 |
| **严格工程图验收（国标图幅 / 尺寸链 / 几何实测 / 防改图误伤）** | `01_Agent技能_Skills/OmniCAD-Skill` | 内置 OQA 验收门禁与 OmniGB 五类专业图纸标准 |
| **AutoCAD 2024 .NET 白名单稳定落图 / AutoLISP / 线稿矢量化审查** | `01_Agent技能_Skills/autocad-automation-skill` | 包含 C# `CadStudio.AutoCAD2024` 插件源码与 `acad_*.py` 检查脚本 |

---

## 快速开始

### 1. 克隆仓库

```powershell
git clone https://github.com/JYX-AT0/cad-automation-hub.git
cd cad-automation-hub
```

### 2. 部署 MCP 服务环境

- **部署 `Autocad-MCP-Pro`**（Windows 需 Python 3.11+）：
  双击运行 `03_配置模板与快速部署_Setup_And_Configs\一键部署Autocad-MCP.bat`，脚本会在 `Autocad-MCP-Pro\.venv` 下安装完整依赖并校验核心模块导入。
- **部署 `multiCAD-mcp`**（或手动创建环境）：
  参考 [03_配置模板与快速部署_Setup_And_Configs/说明.md](03_配置模板与快速部署_Setup_And_Configs/说明.md) 执行对应项目的虚拟环境安装命令。

> ⚠️ **虚拟环境隔离提示**：`Autocad-MCP-Pro` 依赖 `fastmcp>=3.4.5,<4`，与其他锁定旧版 `mcp<2` 的服务存在版本差异，请保持每个 MCP Server 使用独立的 `.venv`。

### 3. 接入 AI 客户端

将 [客户端配置模板](03_配置模板与快速部署_Setup_And_Configs/说明.md#二客户端-mcp-配置示例) 中的 `mcpServers` 片段添加到你的 Claude Desktop、Cursor、Codex 或 Antigravity 配置中，并将 `<INSTALL_DIR>` 替换为本仓库本地路径。

---

## 上游项目与开源协议

本仓库整合了以下优秀的开源项目，各子目录均完整保留了原作者版权声明与开源协议，使用时请遵守对应协议条款：

| 子项目 | 上游来源 | 开源协议 |
| --- | --- | --- |
| `OmniCAD-Skill` | `Haruhi764/OmniCAD-Skill` (V1.3.0) | MIT License |
| `Autocad-MCP-Pro` | `U-C4N/Autocad-MCP` (v1.6.0) | MIT License |
| `multiCAD-mcp` | `AnCode666/multiCAD-mcp` (v0.2.0) | Apache-2.0 License |
| `autocad-automation-skill` | `wzyn20051216/solidworks-automation-skill` (`subskills/autocad-automation`) | MIT License |
