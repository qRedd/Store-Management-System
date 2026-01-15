<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Comenzi - TechShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <script src="js/main.js"></script>
</head>
<body>

    <jsp:include page="navbar.jsp" />
    <div style="height: 100px;"></div>

    <div class="container">
        
        <%
            String filterStatus = request.getParameter("filterStatus");
            String sortOrder = request.getParameter("sortOrder");

            String baseSQL = "SELECT co.id_comanda, co.data_plasarii, c.nume, c.prenume, p.denumire, co.cantitate, co.status_comanda " +
                             "FROM comenzi co " +
                             "JOIN clienti c ON co.id_client = c.id_client " +
                             "JOIN produse p ON co.id_produs = p.id_produs ";
            
            if(filterStatus != null && !filterStatus.isEmpty() && !filterStatus.equals("all")) {
                baseSQL += " WHERE co.status_comanda = ? ";
            }

            String orderByClause = " ORDER BY co.data_plasarii DESC";
            if("date_asc".equals(sortOrder)) orderByClause = " ORDER BY co.data_plasarii ASC";
            else if("client_asc".equals(sortOrder)) orderByClause = " ORDER BY c.nume ASC";
            else if("client_desc".equals(sortOrder)) orderByClause = " ORDER BY c.nume DESC";
            else if("status_asc".equals(sortOrder)) orderByClause = " ORDER BY co.status_comanda ASC";
            
            baseSQL += orderByClause;
        %>

        <form action="delete_comanda_multiple.jsp" method="POST" onsubmit="return confirm('Sigur ștergi comenzile selectate?');">
            
            <div class="d-flex flex-wrap justify-content-between align-items-center sticky-action-bar gap-3">
                
                <div>
                    <h2 class="fw-bold text-dark mb-0">Istoric Comenzi</h2>
                    <p class="text-muted small mb-0">Gestionează statusul livrărilor</p>
                </div>

                <div class="d-flex gap-2 align-items-center filter-box p-2 rounded shadow-sm">
                    <span class="small fw-bold text-uppercase px-2 opacity-75"><i class="fas fa-filter me-1"></i>Filtre:</span>
                    
                    <select class="form-select form-select-sm filter-select" style="width: 150px; font-weight: 500;" 
                            onchange="window.location.href='comenzi.jsp?sortOrder=<%= (sortOrder!=null?sortOrder:"") %>&filterStatus=' + this.value">
                        <option value="all">Toate Statusurile</option>
                        <option value="In procesare" <%= "In procesare".equals(filterStatus) ? "selected" : "" %>>In procesare</option>
                        <option value="Expediata" <%= "Expediata".equals(filterStatus) ? "selected" : "" %>>Expediata</option>
                        <option value="Livrata" <%= "Livrata".equals(filterStatus) ? "selected" : "" %>>Livrata</option>
                        <option value="Anulata" <%= "Anulata".equals(filterStatus) ? "selected" : "" %>>Anulata</option>
                    </select>

                    <div class="vr mx-1"></div>

                    <select class="form-select form-select-sm filter-select" style="width: 160px; font-weight: 500;"
                            onchange="window.location.href='comenzi.jsp?filterStatus=<%= (filterStatus!=null?filterStatus:"all") %>&sortOrder=' + this.value">
                        <option value="date_desc" <%= "date_desc".equals(sortOrder) ? "selected" : "" %>>Cele mai noi</option>
                        <option value="date_asc" <%= "date_asc".equals(sortOrder) ? "selected" : "" %>>Cele mai vechi</option>
                        <option value="client_asc" <%= "client_asc".equals(sortOrder) ? "selected" : "" %>>Client (A-Z)</option>
                        <option value="client_desc" <%= "client_desc".equals(sortOrder) ? "selected" : "" %>>Client (Z-A)</option>
                        <option value="status_asc" <%= "status_asc".equals(sortOrder) ? "selected" : "" %>>Dupa Status</option>
                    </select>
                </div>

                <div>
                    <button type="submit" class="btn btn-danger btn-round px-4 py-2 shadow-sm me-2">
                        <i class="fas fa-trash-alt me-2"></i>Șterge
                    </button>
                    <a href="add_comanda.jsp" class="btn btn-primary btn-round px-4 py-2 shadow-sm">
                        <i class="fas fa-cart-plus me-2"></i>Nouă
                    </a>
                </div>
            </div>

            <div class="card main-card p-3">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr class="text-uppercase small text-secondary">
                                <th class="text-center" style="width: 50px;"><input type="checkbox" class="form-check-input" onClick="toggle(this)"></th>
                                <th>ID</th>
                                <th>Data</th>
                                <th>Client</th>
                                <th>Produs Comandat</th>
                                <th class="text-center">Cant.</th>
                                <th>Status</th>
                                <th class="text-center">Acțiuni</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                PreparedStatement pstmt = null;
                                try {
                                    if(conn != null) {
                                        pstmt = conn.prepareStatement(baseSQL);
                                        if(filterStatus != null && !filterStatus.isEmpty() && !filterStatus.equals("all")) {
                                            pstmt.setString(1, filterStatus);
                                        }

                                        rs = pstmt.executeQuery();
                                        // MODIFICARE AICI: Am adaugat "yyyy" in format
                                        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, HH:mm");
                                        
                                        while(rs.next()) {
                                            int id = rs.getInt("id_comanda");
                                            String status = rs.getString("status_comanda");
                                            Timestamp ts = rs.getTimestamp("data_plasarii");
                                            String dataFormatata = (ts != null) ? sdf.format(ts) : "-";
                                            
                                            String badgeClass = "bg-secondary";
                                            String statusIcon = "fa-circle";
                                            if("Livrata".equals(status)) { badgeClass = "bg-success"; statusIcon = "fa-check-double"; }
                                            else if("In procesare".equals(status)) { badgeClass = "bg-warning text-dark"; statusIcon = "fa-clock"; }
                                            else if("Anulata".equals(status)) { badgeClass = "bg-danger"; statusIcon = "fa-ban"; }
                                            else if("Expediata".equals(status)) { badgeClass = "bg-info text-dark"; statusIcon = "fa-truck-fast"; }
                            %>
                            <tr>
                                <td class="text-center"><input type="checkbox" class="form-check-input" name="selectedIds" value="<%= id %>"></td>
                                <td><span class="badge bg-secondary">#<%= id %></span></td>
                                <td><span class="text-muted small fw-bold"><i class="far fa-calendar me-1"></i> <%= dataFormatata %></span></td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="avatar-circle"><i class="fas fa-user"></i></div>
                                        <div class="fw-bold"><%= rs.getString("nume") %> <%= rs.getString("prenume") %></div>
                                    </div>
                                </td>
                                <td><span class="d-inline-block text-truncate" style="max-width: 200px;"><%= rs.getString("denumire") %></span></td>
                                <td class="text-center"><span class="badge bg-light text-dark border"><i class="fas fa-layer-group text-muted me-1"></i> <%= rs.getInt("cantitate") %></span></td>
                                <td><span class="badge <%= badgeClass %> d-inline-flex align-items-center gap-1"><i class="fas <%= statusIcon %>"></i> <%= status %></span></td>
                                <td class="text-center">
                                    <a href="edit_comanda.jsp?id=<%= id %>" class="btn btn-sm btn-soft-primary shadow-sm px-3"><i class="fas fa-sliders-h me-1"></i> Gestionează</a>
                                </td>
                            </tr>
                            <% 
                                        }
                                    }
                                } catch(Exception e) { out.println("<tr><td colspan='8' class='text-danger'>Eroare: " + e.getMessage() + "</td></tr>"); }
                                finally { 
                                    if(rs!=null) rs.close(); 
                                    if(pstmt!=null) pstmt.close(); 
                                    if(conn!=null) conn.close(); 
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </form>
    </div>
</body>
</html>