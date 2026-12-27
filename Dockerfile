# 实验八：Teedy 容器化镜像
# 基于官方 Jetty JRE11 镜像，将构建产物 war 部署为 ROOT 应用
FROM jetty:11.0-jre11

# war 由 mvn -Pprod -DskipTests install 生成
COPY docs-web/target/docs-web-1.12-SNAPSHOT.war /var/lib/jetty/webapps/ROOT.war

# 文档数据目录（上传文件、索引、缩略图）
ENV JAVA_OPTIONS="-Ddocs.home=/var/lib/teedy/docs"
RUN mkdir -p /var/lib/teedy/docs && chown -R jetty:jetty /var/lib/teedy
VOLUME ["/var/lib/teedy"]

EXPOSE 8080
USER jetty
