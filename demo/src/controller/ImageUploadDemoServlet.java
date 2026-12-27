package controller;

import dao.Db;
import entity.Customer;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import service.impl.CustomerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.UUID;

@WebServlet(urlPatterns = "/upload")
@MultipartConfig
public class ImageUploadDemoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json;charset=utf-8");
        PrintWriter writer = resp.getWriter();

        // 检查是否为文件上传请求
        if (!ServletFileUpload.isMultipartContent(req)) {
            writer.println("<h3>错误：不是文件上传请求</h3>");
            return;
        }

        // 创建临时文件夹（确保有写入权限）
        File tempDir = new File("C:\\tempImg");
        if (!tempDir.exists()) {
            if (!tempDir.mkdirs()) {
                writer.println("<h3>错误：无法创建临时文件夹</h3>");
                return;
            }
            System.out.println("创建临时目录：" + tempDir.getAbsolutePath());
        }

        // 配置文件上传工厂
        DiskFileItemFactory factory = new DiskFileItemFactory();
        factory.setRepository(tempDir);
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setHeaderEncoding("UTF-8");

        try {
            List<FileItem> items = upload.parseRequest(req);
            boolean hasFile = false;

            for (FileItem item : items) {
                if (!item.isFormField()) { // 处理文件字段
                    String fileName = item.getName();
                    if (fileName != null && !fileName.isEmpty()) {
                        hasFile = true;

                        // 提取文件名（修正原代码中的问题）
                        fileName = fileName.substring(fileName.lastIndexOf("\\") + 1);
                        fileName = UUID.randomUUID().toString() + "_" + fileName;

                        // 构建上传路径（关键修改！）
                        // 修改文件保存路径为项目部署路径下的upload目录（确保路径正确性）
                        String uploadPath = req.getServletContext().getRealPath("/upload");
                        File uploadDir = new File(uploadPath);

                        // 确保上传目录存在
                        if (!uploadDir.exists()) {
                            if (!uploadDir.mkdirs()) {
                                writer.println("<h3>错误：无法创建上传目录</h3>");
                                return;
                            }
                            System.out.println("创建上传目录：" + uploadDir.getAbsolutePath());
                        }

                        // 完整文件路径
                        File destFile = new File(uploadDir, fileName);
                        System.out.println("保存文件：" + destFile.getAbsolutePath());

                        // 写入文件
                        try (InputStream in = item.getInputStream();
                             OutputStream out = new FileOutputStream(destFile)) {

                            byte[] buffer = new byte[1024];
                            int bytesRead;
                            while ((bytesRead = in.read(buffer)) != -1) {
                                out.write(buffer, 0, bytesRead);
                            }
                        }

                        // 删除临时文件
                        item.delete();

                        // 返回成功信息（包含访问路径）
                        // 写入文件成功后添加数据库更新
                        String contextPath = req.getContextPath();
                        writer.println("<h3>上传成功</h3>");
                        writer.println("文件名：" + fileName + "<br>");
                        writer.println("保存路径：" + destFile.getAbsolutePath() + "<br>");
                        writer.println("<img src='" + contextPath + "/upload/" + fileName + "' alt='上传的图片' width='200'><br>");
                        writer.println("<a href='" + contextPath + "/uploadForm.jsp'>返回</a>");

                        // 新增：更新用户头像信息到数据库
                        // 文件保存成功后替换这部分
                        Customer customer = (Customer) req.getSession().getAttribute("customer");
                        if (customer != null) {
                            // 确保数据库事务提交
                            Connection conn = null;
                            try {
                                conn = Db.getConn();
                                conn.setAutoCommit(false);

                                customer.setImgUrl(fileName);
                                int result = new CustomerServiceImpl().update(customer);

                                if(result > 0) {
                                    conn.commit();  // 确保事务提交
                                    System.out.println("数据库更新成功：" + fileName);
                                } else {
                                    conn.rollback();
                                    System.out.println("数据库更新失败");
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                                try {
                                    if(conn != null) conn.rollback();
                                } catch (SQLException ex) {
                                    ex.printStackTrace();
                                }
                            } finally {
                                Db.close(conn);
                            }
                        }

                        // 重定向回个人中心页面
                        resp.sendRedirect("infoCenter");
                    }
                }
            }

            if (!hasFile) {
                writer.println("<h3>错误：未选择上传文件</h3>");
                writer.println("<a href='" + req.getContextPath() + "/uploadForm.jsp'>返回</a>");
            }

        } catch (FileUploadException e) {
            writer.println("<h3>上传错误：" + e.getMessage() + "</h3>");
            e.printStackTrace(writer);
        } catch (Exception e) {
            writer.println("<h3>系统错误：" + e.getMessage() + "</h3>");
            e.printStackTrace(writer);
        }
    }
}