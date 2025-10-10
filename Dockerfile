FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5126" ]

# 暴露端口
EXPOSE 5126

LABEL 原项目地址="https://github.com/mopsjaja2/CutTheRopeHTML5"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/ge_sheng_zi-zh"
LABEL Gitee主页="https://gitee.com/firfe/ge_sheng_zi-zh"

# docker buildx build --platform linux/amd64 --tag firfe/ge_sheng_zi:2025.10.10 --load .
# docker buildx build --platform linux/arm64 --tag firfe/ge_sheng_zi:2025.10.10-arm64 --load .

