<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>
<%
    String[] ids = request.getParameterValues("selectedIds");
    if (ids != null && ids.length > 0) {
        PreparedStatement pstmt = null;
        try {
            String sql = "DELETE FROM comenzi WHERE id_comanda = ?";
            pstmt = conn.prepareStatement(sql);
            for (String id : ids) {
                pstmt.setInt(1, Integer.parseInt(id));
                pstmt.addBatch();
            }
            pstmt.executeBatch();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    }
    response.sendRedirect("comenzi.jsp");
    return;
%>