# Marathon GRUB Themes

Marathon styled set of themes for GRUB bootloader

> 这是 [Woysful/Marathon-Grub-Themes](https://github.com/Woysful/Marathon-Grub-Themes) 的自用多分辨率适配拓展。四套主题的背景、字体与图标沿用上游，适配版使用独立配置。

![上游 Marathon GRUB 主题预览](https://github.com/user-attachments/assets/ea8bc33e-3ab7-476b-b71b-3df57b944d2b)

## 主题和分辨率

| 主题 | 多分辨率配置 |
| --- | --- |
| Map Screen | [Marathon-MapScreen](Marathon-MapScreen/theme_adaptive.txt) |
| New Cascadia | [Marathon-NewCascadia](Marathon-NewCascadia/theme_adaptive.txt) |
| Title Screen | [Marathon-TitleScreen](Marathon-TitleScreen/theme_adaptive.txt) |
| UESC | [Marathon-UESC](Marathon-UESC/theme_adaptive.txt) |

- **自动模式 `auto`** 由 GRUB 在启动时挑选固件提供的显示模式，四套主题都用百分比定位菜单和倒计时。背景等比缩放，16:10 屏幕可能留边。
- **16:10 预设**支持请求 `1920x1200`、`2560x1600`、`3200x2000`。
- **16:9 预设**支持请求 `1600x900`、`1920x1080`、`2560x1440`、`3840x2160`。

如果首选分辨率不可用，GRUB 依次尝试预设中的较低分辨率，最后使用 `auto`。同一份主题布局会随实际画面大小变化，字体使用上游固定字号的位图字体。可在 GRUB 菜单按 `c`，运行 `videoinfo` 查看当前固件提供的模式。

## 在 Ubuntu 安装和切换

以下以普通 Ubuntu GRUB 安装为例。双系统先确认默认 GRUB 能启动两个系统。如果安装 Ubuntu 时使用了 TPM 硬件支持的全盘加密，请先查明 snapd 管理的引导配置再操作。 [Ubuntu 问题记录](https://lists.ubuntu.com/archives/foundations-bugs/2026-July/550060.html)

在仓库目录运行，将所选主题整套复制到 `/boot/grub/themes/`。以 Title Screen 为例。

```sh
sudo install -d /boot/grub/themes /etc/default/grub.d
sudo cp -a Marathon-TitleScreen /boot/grub/themes/
```

生成并应用自动分辨率配置。

```sh
fragment=$(sh ./select-theme.sh Marathon-TitleScreen auto) &&
  printf '%s\n' "$fragment" | sudo tee /etc/default/grub.d/99-marathon-theme.cfg >/dev/null &&
  sudo update-grub
```

下次开机即使用新设置。想优先使用 ThinkBook 内屏的原生模式，把生成命令里的 `auto` 改成 `3200x2000`，重新应用即可。外接 4K 屏可以改成 `3840x2160`。切换主题时先复制对应目录，再将命令中的主题名换成该目录名。

`select-theme.sh` 只向标准输出生成配置。要查看可选值，运行 `sh ./select-theme.sh --help`。如果开机菜单隐藏，可在 Ubuntu 的 GRUB 配置里设置 `GRUB_TIMEOUT_STYLE=menu` 和一个非零的 `GRUB_TIMEOUT` 后重新运行 `sudo update-grub`。

恢复原来的 GRUB 外观时，移除本项目的 `99-marathon-theme.cfg`，再运行 `sudo update-grub`。想使用上游原版布局，可以按[上游说明](https://github.com/Woysful/Marathon-Grub-Themes#install)手动选择对应的 `theme_*.txt`。

## 来源和许可

- 上游项目及主题作者 [Woysful/Marathon-Grub-Themes](https://github.com/Woysful/Marathon-Grub-Themes)。
- [GPL-3.0 许可证](LICENSE)。
