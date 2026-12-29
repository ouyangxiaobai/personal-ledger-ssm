# 个人收支记账与预算管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/55227) · [GitHub](https://github.com/ouyangxiaobai/personal-ledger-ssm) · [Gitee](https://gitee.com/asdfasdasdfe/personal-ledger-ssm)

账本按分类记录收入和支出，预算模块用于对照计划与实际支出。录入流程可从 ShouzhiRecordController 进入，统计和分析逻辑分别集中在 FinancialCountController 与 FinancialAnalysisController。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 收支类别维护

![收支类别维护](docs/1.png)

### 收入登记

![收入登记](docs/2.png)

### 支出登记

![支出登记](docs/3.png)

### 收支趋势

![收支趋势](docs/4.png)

### 分类占比

![分类占比](docs/5.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 8 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE ssm_gerencaiwu_sys CHARACTER SET utf8mb4;
USE ssm_gerencaiwu_sys;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 在 [db.properties](src/db.properties) 填写 jdbc.url、jdbc.username 和 jdbc.password。前台从 index.jsp 打开，后台页面位于 admin 目录。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/ssm_gerencaiwu_sys`，访问 `http://localhost:8080/ssm_gerencaiwu_sys/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

使用虚构账本录入 100 元收入和 30 元支出，按同一日期范围查看统计。检查两笔记录的分类和金额，确认收支差额为 70 元。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
aopalliance-1.0.jar
asm-3.3.1.jar
aspectjweaver-1.6.11.jar
cglib-2.2.2.jar
commons-codec-1.9.jar
commons-dbcp-1.2.2.jar
commons-fileupload-1.3.1.jar
commons-io-2.4.jar
commons-logging-1.1.1.jar
commons-pool-1.3.jar
fastjson-1.1.15.jar
jackson-annotations-2.4.0.jar
jackson-core-2.4.2.jar
jackson-databind-2.4.2.jar
javassist-3.17.1-GA.jar
javax.servlet-api-3.1.0.jar
javax.servlet.jsp-api-2.3.1.jar
json.jar
jstl-1.2.jar
junit-4.9.jar
log4j-1.2.17.jar
log4j-api-2.0-rc1.jar
log4j-core-2.0-rc1.jar
mybatis-3.2.7.jar
mybatis-spring-1.2.2.jar
mysql-connector-java-8.0.17.jar
slf4j-api-1.7.5.jar
slf4j-log4j12-1.7.5.jar
spring-aop-4.1.3.RELEASE.jar
spring-aspects-4.1.3.RELEASE.jar
spring-beans-4.1.3.RELEASE.jar
spring-context-4.1.3.RELEASE.jar
spring-context-support-4.1.3.RELEASE.jar
spring-core-4.1.3.RELEASE.jar
spring-expression-4.1.3.RELEASE.jar
spring-jdbc-4.1.3.RELEASE.jar
spring-jms-4.1.3.RELEASE.jar
spring-messaging-4.1.3.RELEASE.jar
spring-tx-4.1.3.RELEASE.jar
spring-web-4.1.3.RELEASE.jar
spring-webmvc-4.1.3.RELEASE.jar
ueditor-1.1.2.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
