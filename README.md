# 割绳子

经典割绳子游戏，共有300(25*12)关卡。

原项目没有README文件。

- 原项目地址
  - 官网 https://cut-the-rope.netlify.app/
  - GitHub仓库 https://github.com/mopsjaja2/CutTheRopeHTML5
- 我汉化和构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/ge_sheng_zi-zh
  - Gitee仓库 https://gitee.com/firfe/ge_sheng_zi-zh

## 汉化&修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：2025年10月10日

首先感谢原作者的开源。  
原项目没有中文和docker镜像，我汉化和制作了docker镜像。

项目中的文字都是用字母图片拼接而成，没有使用中文字体。因此部分汉化是重新制作图片，有的是添加文字，有的没有汉化。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。

### 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5126`。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/ge_sheng_zi:2025.10.10
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/ge_sheng_zi:2025.10.10-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/ge_sheng_zi:2025.10.10
    ```
  - ARM64镜像
    ```bash
    firfe/ge_sheng_zi:2025.10.10-arm64
    ```

### docker run 命令部署

```bash
docker run -d \
--name ge_sheng_zi \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5126:5126 \
swr.cn-north-4.myhuaweicloud.com/firfe/ge_sheng_zi:2025.10.10
```
在命令最后追加`-p 端口`自定义端口

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: ge_sheng_zi
services:
  ge_sheng_zi:
    container_name: ge_sheng_zi
    image: swr.cn-north-4.myhuaweicloud.com/firfe/ge_sheng_zi:2025.10.10
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5126:5126
    # 指定端口
    # command: ["-p", "自定义端口"] 
```

### 修改说明

修改部分具体见 [修改说明](./修改说明.md)。

### 效果截图

| ![首页](图片/首页.png) | ![游戏画面](图片/游戏画面.png) |
| --- | --- |
