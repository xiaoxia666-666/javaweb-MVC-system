# javaweb-_MVC-
基于 **JSP + Servlet + JavaBean + JDBC** 实现的传统 Java Web 项目，采用 **MVC 模式与三层架构**，运行于 Tomcat，数据库使用 MySQL。

## 技术栈

- **JSP**：页面展示与动态数据渲染
- **Servlet**：接收请求、参数处理、页面跳转
- **JavaBean / Entity**：封装实体数据
- **JDBC**：数据库连接与 SQL 执行
- **MySQL**：数据存储
- **Tomcat**：Web 应用服务器
- **HTML / CSS / JavaScript**：页面结构、样式与基础交互
- **Maven**：依赖管理与项目构建
- **JSTL / EL**：JSP 页面数据展示（可选）

## 架构设计

项目采用传统 Java Web 的 MVC 模式和三层架构：

```text
浏览器
  ↓ HTTP 请求
JSP 页面（View）
  ↓
Servlet（Controller）
  ↓ 调用
Service（业务逻辑层）
  ↓ 调用
DAO（数据访问层）
  ↓ JDBC / SQL
MySQL 数据库
