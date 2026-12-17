# 英语词典脚本

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

运行前按 [工程声明](../pyproject.toml) 准备 [**Python**](https://www.python.org/) 3.11 及以上。工程虚拟环境位于 `../.venv`。依赖已满足时跳过下载。缺少依赖时，在安装提示处直接回车同意，输入任意字符或按 Ctrl+C 取消。

自动选源时只读取公网出口地区码。中国大陆优先尝试清华镜像，速度过低或请求失败后尝试 [**PyPI**](https://pypi.org/)。境外或地区未知时只探测官方源。显式索引、代理和离线配置交由 `pip` 处理。

## 一、目录与用法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

### [bootstrap.py](./bootstrap.py)

> **目的：** 检查运行或打包依赖并分发操作。

- 在本目录使用 `python bootstrap.py run` 启动应用，日志写入系统临时目录的 `JobsEnglishWordBook-<操作>.log`。
- `python bootstrap.py build` 将清理本应用旧的 `../../dist`，新包放入按时间命名的子目录。

### [build.py](./build.py)

> **目的：** 生成本机平台的应用及安装包。

- 由 `bootstrap.py build` 调用，使用 [**PyInstaller**](https://pyinstaller.org/) 打包。

### [launch.py](./launch.py)

> **目的：** 为打包后的应用提供启动入口。

- 日常开发通过 `bootstrap.py run` 进入。

### [build_catalog.py](./build_catalog.py)

> **目的：** 生成离线词库。

- 根据词库原始数据构建索引，重新生成会更新本地词库。

### [artifact_shortcuts.py](./artifact_shortcuts.py)

> **目的：** 管理应用和安装包的快捷入口。

- 打包时在交付目录更新指向当次产物的快捷入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
