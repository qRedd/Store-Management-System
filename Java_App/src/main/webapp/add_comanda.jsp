<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<%
String mesajEroare = "";
if (request.getMethod().equalsIgnoreCase("POST")) {
	try {
		int idClient = Integer.parseInt(request.getParameter("id_client"));
		int idProdus = Integer.parseInt(request.getParameter("id_produs"));
		int cantitate = Integer.parseInt(request.getParameter("cantitate"));
		String status = "In procesare";
		String plata = request.getParameter("metoda_plata");

		if (cantitate <= 0) {
	mesajEroare = "Eroare: Cantitatea trebuie să fie minim 1!";
		} else {
	// Verificare stoc
	PreparedStatement psCheck = conn.prepareStatement("SELECT stoc FROM produse WHERE id_produs = ?");
	psCheck.setInt(1, idProdus);
	ResultSet rsCheck = psCheck.executeQuery();

	if (rsCheck.next()) {
		int stocCurent = rsCheck.getInt("stoc");
		if (cantitate > stocCurent) {
			mesajEroare = "Eroare: Stoc insuficient! Mai sunt doar " + stocCurent + " bucăți.";
		} else {
			// Inserare comandă
			String sql = "INSERT INTO comenzi (id_client, id_produs, cantitate, status_comanda, metoda_plata) VALUES (?, ?, ?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, idClient);
			ps.setInt(2, idProdus);
			ps.setInt(3, cantitate);
			ps.setString(4, status);
			ps.setString(5, plata);
			ps.executeUpdate();
			ps.close(); // Inchidem statement

			// Update stoc
			String updateStoc = "UPDATE produse SET stoc = stoc - ? WHERE id_produs = ?";
			PreparedStatement psUpdate = conn.prepareStatement(updateStoc);
			psUpdate.setInt(1, cantitate);
			psUpdate.setInt(2, idProdus);
			psUpdate.executeUpdate();
			psUpdate.close(); // Inchidem statement

			// CRITIC: Inchidem conexiunea INAINTE de redirect
			if (conn != null)
				conn.close();

			response.sendRedirect("comenzi.jsp");
			return;
		}
	}
	rsCheck.close();
	psCheck.close();
		}
	} catch (Exception e) {
		mesajEroare = "Eroare: " + e.getMessage();
	}
}
%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Comandă Nouă</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/style.css">
<script src="js/main.js"></script>
</head>
<body>
	<jsp:include page="navbar.jsp" />
	<div style="height: 80px;"></div>

	<div class="form-container-center">
		<div class="card form-card">
			<div class="form-header header-purple">
				<h4 class="mb-0">
					<i class="fas fa-cart-plus me-2"></i>Adaugă Comandă
				</h4>
			</div>
			<div class="card-body p-4">
				<%
				if (!mesajEroare.isEmpty()) {
				%>
				<div class="alert alert-danger"><%=mesajEroare%></div>
				<%
				}
				%>

				<form method="post" action="add_comanda.jsp">
					<div class="form-floating mb-3">
						<select class="form-select" id="client" name="id_client" required>
							<option value="" selected disabled>Alege un client...</option>
							<%
							try {
								if (conn != null && !conn.isClosed()) {
									Statement stmt2 = conn.createStatement();
									ResultSet rs2 = stmt2.executeQuery("SELECT * FROM clienti");
									while (rs2.next()) {
								out.println("<option value='" + rs2.getInt("id_client") + "'>" + rs2.getString("nume") + " "
										+ rs2.getString("prenume") + "</option>");
									}
									rs2.close();
									stmt2.close();
								}
							} catch (Exception e) {
							}
							%>
						</select> <label for="client">Client</label>
					</div>

					<div class="form-floating mb-3">
						<select class="form-select" id="produs" name="id_produs" required>
							<option value="" selected disabled>Alege un produs...</option>
							<%
							try {
								if (conn != null && !conn.isClosed()) {
									Statement stmt3 = conn.createStatement();
									ResultSet rs3 = stmt3.executeQuery("SELECT * FROM produse WHERE stoc > 0");
									while (rs3.next()) {
								out.println("<option value='" + rs3.getInt("id_produs") + "'>" + rs3.getString("denumire") + " (Stoc: "
										+ rs3.getInt("stoc") + ")</option>");
									}
									rs3.close();
									stmt3.close();
								}
							} catch (Exception e) {
							}
							%>
						</select> <label for="produs">Produs</label>
					</div>

					<div class="form-floating mb-3">
						<input type="number" class="form-control" id="cantitate"
							name="cantitate" min="1" required> <label for="cantitate">Cantitate</label>
					</div>

					<div class="form-floating mb-4">
						<select class="form-select" id="plata" name="metoda_plata">
							<option value="Ramburs">Ramburs (La livrare)</option>
							<option value="Card">Card Online</option>
							<option value="OP">Ordin de Plată</option>
						</select> <label for="plata">Metoda de Plată</label>
					</div>

					<div class="d-grid gap-2">
						<button type="submit" class="btn btn-primary btn-lg">Plasează
							Comanda</button>
						<a href="comenzi.jsp" class="btn btn-outline-secondary">Anulează</a>
					</div>
				</form>
			</div>
		</div>
	</div>
	<%
	if (conn != null && !conn.isClosed())
		conn.close();
	%>
</body>
</html>