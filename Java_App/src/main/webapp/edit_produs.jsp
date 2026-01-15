<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<%
    String id = request.getParameter("id");
    String denumire="", categorie="", descriere="";
    String mesajEroare = "";
    double pret=0.0;
    int stoc=0;

    try {
        // 1. UPDATE LOGIC
        if (request.getMethod().equalsIgnoreCase("POST")) {
            double newPret = Double.parseDouble(request.getParameter("pret"));
            int newStoc = Integer.parseInt(request.getParameter("stoc"));

            // VALIDARE BACKEND
            if (newPret < 0 || newStoc < 0) {
                mesajEroare = "Prețul și stocul nu pot fi negative!";
                // Pastram valorile introduse
                denumire = request.getParameter("denumire");
                pret = newPret;
                stoc = newStoc;
                categorie = request.getParameter("categorie");
                descriere = request.getParameter("descriere");
            } else {
                String sql = "UPDATE produse SET denumire=?, pret=?, categorie=?, stoc=?, descriere=? WHERE id_produs=?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, request.getParameter("denumire"));
                ps.setDouble(2, newPret);
                ps.setString(3, request.getParameter("categorie"));
                ps.setInt(4, newStoc);
                ps.setString(5, request.getParameter("descriere"));
                ps.setString(6, id);
                ps.executeUpdate();
                ps.close(); // <--- INCHIDERE

                response.sendRedirect("produse.jsp");
                return; // <--- STOP EXECUȚIE
            }
        }

        // 2. LOAD DATA
        if (id != null && request.getMethod().equalsIgnoreCase("GET")) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM produse WHERE id_produs=?");
            ps.setString(1, id);
            ResultSet rsLoad = ps.executeQuery();
            if(rsLoad.next()){ 
                denumire = rsLoad.getString("denumire");
                categorie = rsLoad.getString("categorie");
                pret = rsLoad.getDouble("pret");
                stoc = rsLoad.getInt("stoc");
                descriere = rsLoad.getString("descriere");
            }
            rsLoad.close();
            ps.close(); // <--- INCHIDERE
        }
    } catch(Exception e) { 
        mesajEroare = "Eroare: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Editare Produs</title>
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
                <h4 class="mb-0"><i class="fas fa-box-open me-2"></i>Modifică Produs</h4>
            </div>

            <div class="card-body p-4">
                <% if (!mesajEroare.isEmpty()) { %>
                <div class="alert alert-danger"><%= mesajEroare %></div>
                <% } %>

                <form method="post" action="edit_produs.jsp?id=<%= id %>">
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="denumire" name="denumire" value="<%= denumire %>" required> 
                        <label for="denumire">Denumire Produs</label>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <select class="form-select" id="categorie" name="categorie">
                                    <option value="Laptop" <%= categorie.equals("Laptop") ? "selected" : "" %>>Laptop</option>
                                    <option value="Periferice" <%= categorie.equals("Periferice") ? "selected" : "" %>>Periferice</option>
                                    <option value="Monitor" <%= categorie.equals("Monitor") ? "selected" : "" %>>Monitor</option>
                                    <option value="Componente" <%= categorie.equals("Componente") ? "selected" : "" %>>Componente</option>
                                </select> 
                                <label for="categorie">Categorie</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="number" step="0.01" class="form-control" id="pret" name="pret" value="<%= pret %>" min="0" required> 
                                <label for="pret">Preț (RON)</label>
                            </div>
                        </div>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="number" class="form-control" id="stoc" name="stoc" value="<%= stoc %>" min="0" required> 
                        <label for="stoc">Stoc</label>
                    </div>

                    <div class="form-floating mb-4">
                        <textarea class="form-control" id="descriere" name="descriere" style="height: 100px"><%= descriere %></textarea>
                        <label for="descriere">Descriere</label>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-warning text-white btn-lg">Salvează Modificările</button>
                        <a href="produse.jsp" class="btn btn-outline-secondary">Anulează</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% if(conn!=null) conn.close(); %>
</body>
</html>