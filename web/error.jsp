<%@ page isErrorPage="true" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<h1>Lỗi khi thêm!</h1>
<pre>
<% 
    if (exception != null) {
        exception.printStackTrace(new java.io.PrintWriter(out));
    } else { 
        out.println("Không có thông tin lỗi!"); 
    }
%>
</pre>