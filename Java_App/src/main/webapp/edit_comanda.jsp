<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>
<%@ page import="java.text.SimpleDateFormat"%>

<%
    String id = request.getParameter("id");
    String mesajEroare = "";
    
    // Variabile pentru pre-populare formular
    int currentClientId = 0;
    int currentProdusId = 0;
    int currentQty = 0;
    String currentStatus = "";
    String currentPlata = "";
    String dataPlasarii = "-";

    try {
        // ==========================================
        // 1. PROCESARE FORMULAR (POST - UPDATE)
        // ==========================================
        if (request.getMethod().equalsIgnoreCase("POST")) {
            // Preluam datele noi din formular
            int newClientId = Integer.parseInt(request.getParameter("id_client"));
            int newProdusId = Integer.parseInt(request.getParameter("id_produs"));
            int newQty = Integer.parseInt(request.getParameter("cantitate"));
            String newStatus = request.getParameter("status_comanda");
            String newPlata = request.getParameter("metoda_plata");

            if (newQty <= 0) {
                mesajEroare = "Cantitatea trebuie să fie minim 1!";
            } else {
                // INCEPEM TRANZACTIA (Totul sau nimic)
                conn.setAutoCommit(false); 
                boolean success = true;

                try {
                    // PAS A: Aflam datele VECHI ale comenzii (pentru a repara stocul)
                    String sqlOld = "SELECT id_produs, cantitate, status_comanda FROM comenzi WHERE id_comanda = ?";
                    PreparedStatement psOld = conn.prepareStatement(sqlOld);
                    psOld.setString(1, id);
                    ResultSet rsOld = psOld.executeQuery();
                    
                    if (rsOld.next()) {
                        int oldProdusId = rsOld.getInt("id_produs");
                        int oldQty = rsOld.getInt("cantitate");
                        String oldStatus = rsOld.getString("status_comanda");

                        // PAS B: RESTAURAM STOCUL VECHI (Daca comanda veche luase produse din stoc)
                        // Punem inapoi produsele vechi pe raft ca sa fim "pe zero"
                        if (!"Anulata".equals(oldStatus)) {
                            PreparedStatement psRestock = conn.prepareStatement("UPDATE produse SET stoc = stoc + ? WHERE id_produs = ?");
                            psRestock.setInt(1, oldQty);
                            psRestock.setInt(2, oldProdusId);
                            psRestock.executeUpdate();
                            psRestock.close();
                        }

                        // PAS C: VERIFICAM SI SCADEM STOCUL NOU
                        // Daca noua comanda este valida (nu e Anulata), incercam sa luam produsele noi
                        if (!"Anulata".equals(newStatus)) {
                            // 1. Verificam daca avem destule produse NOI
                            PreparedStatement psCheck = conn.prepareStatement("SELECT stoc FROM produse WHERE id_produs = ?");
                            psCheck.setInt(1, newProdusId);
                            ResultSet rsCheck = psCheck.executeQuery();
                            
                            if (rsCheck.next()) {
                                int stocDisponibil = rsCheck.getInt("stoc"); // Acum include si ce am pus inapoi la Pasul B (daca e acelasi produs)
                                
                                if (stocDisponibil < newQty) {
                                    mesajEroare = "Stoc insuficient pentru noul produs! Disponibil: " + stocDisponibil;
                                    success = false; // Marcam ca a esuat
                                } else {
                                    // 2. Avem stoc, il scadem
                                    PreparedStatement psDeduct = conn.prepareStatement("UPDATE produse SET stoc = stoc - ? WHERE id_produs = ?");
                                    psDeduct.setInt(1, newQty);
                                    psDeduct.setInt(2, newProdusId);
                                    psDeduct.executeUpdate();
                                    psDeduct.close();
                                }
                            }
                            rsCheck.close();
                            psCheck.close();
                        }
                    }
                    rsOld.close();
                    psOld.close();

                    // PAS D: UPDATE FINAL LA COMANDA (Doar daca stocul a fost OK)
                    if (success) {
                        String sqlUpdate = "UPDATE comenzi SET id_client=?, id_produs=?, cantitate=?, status_comanda=?, metoda_plata=? WHERE id_comanda=?";
                        PreparedStatement psUpd = conn.prepareStatement(sqlUpdate);
                        psUpd.setInt(1, newClientId);
                        psUpd.setInt(2, newProdusId);
                        psUpd.setInt(3, newQty);
                        psUpd.setString(4, newStatus);
                        psUpd.setString(5, newPlata);
                        psUpd.setString(6, id);
                        psUpd.executeUpdate();
                        psUpd.close();
                        
                        conn.commit(); // SALVAM MODIFICARILE
                        response.sendRedirect("comenzi.jsp");
                        return;
                    } else {
                        conn.rollback(); // ANULAM TOT DACA NU E STOC
                    }

                } catch (Exception ex) {
                    conn.rollback(); // ANULAM IN CAZ DE EROARE SQL
                    mesajEroare = "Eroare tranzacție: " + ex.getMessage();
                } finally {
                    conn.setAutoCommit(true); // Resetam conexiunea la normal
                }
            }
        }

        // ==========================================
        // 2. INCARCARE DATE (GET - PENTRU AFISARE)
        // ==========================================
        if (id != null) {
            String sqlSelect = "SELECT * FROM comenzi WHERE id_comanda = ?";
            PreparedStatement ps = conn.prepareStatement(sqlSelect);
            ps.setString(1, id);
            ResultSet rsLoad = ps.executeQuery();
            
            if (rsLoad.next()) {
                currentClientId = rsLoad.getInt("id_client");
                currentProdusId = rsLoad.getInt("id_produs");
                currentQty = rsLoad.getInt("cantitate");
                currentStatus = rsLoad.getString("status_comanda");
                currentPlata = rsLoad.getString("metoda_plata");
                
                Timestamp ts = rsLoad.getTimestamp("data_plasarii");
                if (ts != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, HH:mm");
                    dataPlasarii = sdf.format(ts);
                }
            }
            rsLoad.close();
            ps.close();
        }
    } catch (Exception e) {
        mesajEroare = "Eroare generală: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Editare Completă Comandă</title>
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
                <h4 class="mb-0"><i class="fas fa-edit me-2"></i>Editează Comanda #<%= id %></h4>
            </div>

            <div class="card-body p-4">
                
                <% if (!mesajEroare.isEmpty()) { %>
                    <div class="alert alert-danger"><%= mesajEroare %></div>
                <% } %>

                <form method="post" action="edit_comanda.jsp?id=<%=id%>">

                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" value="<%=dataPlasarii%>" disabled readonly> 
                        <label>Data Plasării (Nu se modifică)</label>
                    </div>

                    <div class="form-floating mb-3">
                        <select class="form-select" id="client" name="id_client" required>
                            <%
                            try {
                                Statement stmtC = conn.createStatement();
                                ResultSet rsC = stmtC.executeQuery("SELECT id_client, nume, prenume FROM clienti ORDER BY nume ASC");
                                while (rsC.next()) {
                                    int cId = rsC.getInt("id_client");
                                    String selected = (cId == currentClientId) ? "selected" : "";
                                    out.println("<option value='" + cId + "' " + selected + ">" + rsC.getString("nume") + " " + rsC.getString("prenume") + "</option>");
                                }
                                rsC.close(); stmtC.close();
                            } catch (Exception e) {}
                            %>
                        </select> 
                        <label for="client">Client</label>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-md-8">
                            <div class="form-floating">
                                <select class="form-select" id="produs" name="id_produs" required>
                                    <%
                                    try {
                                        Statement stmtP = conn.createStatement();
                                        ResultSet rsP = stmtP.executeQuery("SELECT id_produs, denumire, stoc FROM produse ORDER BY denumire ASC");
                                        while (rsP.next()) {
                                            int pId = rsP.getInt("id_produs");
                                            String pName = rsP.getString("denumire");
                                            int pStoc = rsP.getInt("stoc");
                                            
                                            // Daca e produsul curent, il afisam ca selectat
                                            String selected = (pId == currentProdusId) ? "selected" : "";
                                            
                                            // UX: Aratam stocul disponibil in lista
                                            out.println("<option value='" + pId + "' " + selected + ">" + pName + " (Stoc disp: " + pStoc + ")</option>");
                                        }
                                        rsP.close(); stmtP.close();
                                    } catch (Exception e) {}
                                    %>
                                </select>
                                <label for="produs">Produs</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="number" class="form-control fw-bold" id="cantitate" name="cantitate" value="<%=currentQty%>" min="1" required> 
                                <label for="cantitate">Cantitate</label>
                            </div>
                        </div>
                    </div>

                    <hr class="my-4" style="border-color: rgba(0, 0, 0, 0.1);">

                    <div class="form-floating mb-3">
                        <select class="form-select" id="status" name="status_comanda">
                            <option value="In procesare" <%="In procesare".equals(currentStatus) ? "selected" : ""%>>In procesare</option>
                            <option value="Expediata" <%="Expediata".equals(currentStatus) ? "selected" : ""%>>Expediata</option>
                            <option value="Livrata" <%="Livrata".equals(currentStatus) ? "selected" : ""%>>Livrata</option>
                            <option value="Anulata" <%="Anulata".equals(currentStatus) ? "selected" : ""%>>Anulata</option>
                        </select> 
                        <label for="status">Status Comandă</label>
                    </div>

                    <div class="form-floating mb-4">
                        <select class="form-select" id="plata" name="metoda_plata">
                            <option value="Ramburs" <%="Ramburs".equals(currentPlata) ? "selected" : ""%>>Ramburs</option>
                            <option value="Card" <%="Card".equals(currentPlata) ? "selected" : ""%>>Card Online</option>
                            <option value="OP" <%="OP".equals(currentPlata) ? "selected" : ""%>>Ordin de Plată</option>
                        </select> 
                        <label for="plata">Metoda de Plată</label>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-warning text-white btn-lg">Salvează Modificările</button>
                        <a href="comenzi.jsp" class="btn btn-outline-secondary">Anulează</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% if (conn != null) conn.close(); %>
</body>
</html>