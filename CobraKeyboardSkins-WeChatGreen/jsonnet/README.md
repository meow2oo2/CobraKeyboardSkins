# 「CobraKeyboardSkins」



## 项目概述

本项目使用 [Jsonnet](https://jsonnet.org/) 语言，编译生成适用于元书/仓输入法的 YAML 格式键盘皮肤配置文件。

支持双app应用（cskin/hskin）、亮暗主题、横竖屏自适应、iPhone/iPad设备兼容。

---

## 项目结构


```text
jsonnet/
├── keyboard/                  # 配置层
│   └──                        # 键盘组装文件
│
├── lib/
│   ├── basic/                 # 参数层
│   │   └──                    # 颜色、大小、偏移等基础参数
│   │
│   ├── inputs/                # 行为层
│   │   └──                    # 点击、滑动、长按等输入参数
│   │
│   ├── layouts/               # 布局层
│   │   └──                    # 可复用的键盘布局结构
│   │
│   ├── processors/            # 处理层
│   │   └──                    # 核心逻辑处理
│   │
│   ├── styles/                # 样式层
│   │   └──                    # 背景、前景、动画等样式定义
│   │
│   ├── imports.libsonnet      # 统一入口
│   │
│   └── utils.libsonnet        # 工具库
│
├── main.jsonnet               # 主文件
│
├── main.py                    # 执行脚本
│
└── README.md                  # 说明文档
```

## 编译

**前置条件：** 安装 [Jsonnet](https://github.com/google/go-jsonnet)

## 编译方法

```bash
# 在 jsonnet/keyboard/ 目录下，编译调试 test.jsonnet
jsonnet .\test.jsonnet -o .\test.yaml -J .

# 如果「有」light/dark文件夹存放素材，在 jsonnet/ 目录下编译主文件
jsonnet -S -m . main.jsonnet

# 如果「没」light/dark文件夹存放素材，在 jsonnet/ 目录下编译主文件
jsonnet -c -S -m . main.jsonnet

# 在 jsonnet/ 目录下，通过 Python 脚本编译主文件
python main.py
```

### 编译参数说明

- `-J`：指定 Jsonnet 库搜索路径（当前目录）
- `-o`：指定输出文件路径
- `-c`：创建输出文件路径（路径存在时，不会全量覆盖）
- `-S`：输出为字符串格式
- `-m`：指定输出目录（多文件模式）
- `--ext-str`：传递外部变量（如 theme、orientation）

### 函数式配置

键盘布局文件（如 `pinyin_26.jsonnet`）是一个接受 4 个参数的函数：

```jsonnet
function(app, device, orientation, theme)
```

- `app`：皮肤模式，`"cskin"` 或 `"hskin"`
- `device`：设备类型，`"iphone"` 或 `"ipad"`
- `orientation`：屏幕方向，`"portrait"` 或 `"landscape"` 或 `"floating"`
- `theme`：颜色主题，`"light"` 或 `"dark"`

## **APP**使用指南

- **仓输入法：** 访问 [官方文档](https://ihsiao.com/apps/hamster/docs/)
- **元书输入法：** 访问 [官方文档](https://ihsiao.com/apps/hamster/v3/docs/)
