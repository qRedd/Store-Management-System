<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<%
    String id = request.getParameter("id");
    String nume = "", prenume = "", email = "", telefon = "", adresa = "";
    String mesajEroare = "";

    try {
        // 1. UPDATE LOGIC
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String sql = "UPDATE clienti SET nume=?, prenume=?, email=?, telefon=?, adresa=? WHERE id_client=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, request.getParameter("nume"));
            ps.setString(2, request.getParameter("prenume"));
            ps.setString(3, request.getParameter("email"));
            ps.setString(4, request.getParameter("telefon"));
            ps.setString(5, request.getParameter("adresa"));
            ps.setString(6, id);
            ps.executeUpdate();
            ps.close(); // <--- INCHIDERE RESURSA
            
            response.sendRedirect("clienti.jsp");
            return; // <--- STOP EXECUȚIE
        }

        // 2. LOAD DATA
        if (id != null) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM clienti WHERE id_client=?");
            ps.setString(1, id);
            ResultSet rsLoad = ps.executeQuery();
            if (rsLoad.next()) {
                nume = rsLoad.getString("nume");
                prenume = rsLoad.getString("prenume");
                email = rsLoad.getString("email");
                telefon = rsLoad.getString("telefon");
                adresa = rsLoad.getString("adresa");
            }
            rsLoad.close();
            ps.close(); // <--- INCHIDERE RESURSA
        }
    } catch (Exception e) {
        mesajEroare = "Eroare: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Editare Client</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/style.css">
<script src="js/main.js"></script>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div style="height: 80px;"></div>

    <div class="form-container-center">
        <div class="card form-card">
            <div class="form-header header-orange">
                <h4 class="mb-0"><i class="fas fa-user-edit me-2"></i>Modifică Client</h4>
            </div>

            <div class="card-body p-4">
                <% if (!mesajEroare.isEmpty()) { %>
                <div class="alert alert-danger"><%=mesajEroare%></div>
                <% } %>
                <form method="post" action="edit_client.jsp?id=<%=id%>">
                    <div class="row g-2 mb-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="nume" name="nume" value="<%=nume%>" required> 
                                <label for="nume">Nume</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="prenume" name="prenume" value="<%=prenume%>" required> 
                                <label for="prenume">Prenume</label>
                            </div>
                        </div>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="email" class="form-control" id="email" name="email" value="<%=email%>" required> 
                        <label for="email">Email</label>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="telefon" name="telefon" value="<%=telefon%>"> 
                        <label for="telefon">Telefon</label>
                    </div>

                    <div class="form-floating mb-4">
                        <input type="text" class="form-control" id="adresa" name="adresa" value="<%=adresa%>"> 
                        <label for="adresa">Adresa</label>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-warning text-white btn-lg">Salvează Modificările</button>
                        <a href="clienti.jsp" class="btn btn-outline-secondary">Anulează</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% if (conn != null) conn.close(); %>
</body>
</html>