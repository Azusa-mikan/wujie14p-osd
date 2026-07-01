# wujie14p-osd

机械革命 无界14 Pro（7840HS）Linux 下 EC OSD。

## 功能

- 读取 EC 寄存器 0xe4，获取当前硬件性能模式
- 按 Fn+F1 切换模式时自动弹出 GNOME 原生 OSD
- 拔电时自动跟随 EC 行为弹出通知

## 依赖

- `ec_sys` — 内核模块，暴露 EC 寄存器空间
- `ecpeek` — SUID capability helper，用户态读取 EC 寄存器（安装时编译）
- GNOME Shell 扩展（如果你用GNOME） — 调用原生 OSD 窗口
- `notify-send` 命令 — 发送通知（伪OSD）

## 安装

```bash
git clone https://github.com/Azusa-mikan/wujie14p-osd.git
cd wujie14p-osd
bash ./install.sh
```

## 使用

安装后守护进程自动后台运行。按 Fn+F1 切换性能模式即可。

GNOME 用户如果没有OSD出现，注销一次随后激活扩展即可

## 硬件兼容性
已在以下环境验证：
| 项目 | 值 |
|------|------|
| 整机 | MECHREVO WUJIE14 PRO |
| CPU | AMD Ryzen 7 7840HS |
| BIOS | INSYDE T140\_PHX\_V20 |
| 内核 | 7.0.14-arch1-1 |
| 桌面 | GNOME 50 (Wayland) |

## TODO

- [ ] 补全其它功能提示（风扇转速、温度、充电状态等）
