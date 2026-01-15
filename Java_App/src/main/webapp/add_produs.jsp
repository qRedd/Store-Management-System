<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>
<%
String mesajEroare = "";
if (request.getMethod().equalsIgnoreCase("POST")) {
	try {
		double pret = Double.parseDouble(request.getParameter("pret"));
		int stoc = Integer.parseInt(request.getParameter("stoc"));
		if (pret < 0 || stoc < 0) {
	mesajEroare = "Prețul și stocul nu pot fi negative!";
		} else {
	PreparedStatement ps = conn.prepareStatement(
			"INSERT INTO produse (denumire, pret, categorie, descriere, stoc) VALUES (?, ?, ?, ?, ?)");
	ps.setString(1, request.getParameter("denumire"));
	ps.setDouble(2, pret);
	ps.setString(3, request.getParameter("categorie"));
	ps.setString(4, request.getParameter("descriere"));
	ps.setInt(5, stoc);
	ps.executeUpdate();
	ps.close(); // Inchidem statement

	// CRITIC: Inchidem conexiunea inainte de redirect
	if (conn != null)
		conn.close();

	response.sendRedirect("produse.jsp");
	return;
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
<title>Produs Nou</title>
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
			<div class="form-header header-green">
				<h4 class="mb-0">
					<i class="fas fa-box-open me-2"></i>Produs Nou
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
				<form method="post" action="add_produs.jsp">
					<div class="form-floating mb-3">
						<input type="text" class="form-control" name="denumire" required><label>Denumire</label>
					</div>
					<div class="row g-2 mb-3">
						<div class="col-md-6">
							<div class="form-floating">
								<select class="form-select" name="categorie">
									<option value="Laptop">Laptop</option>
									<option value="Periferice">Periferice</option>
									<option value="Monitor">Monitor</option>
									<option value="Componente">Componente</option>
								</select> <label>Categorie</label>
							</div>
						</div>
						<div class="col-md-6">
							<div class="form-floating">
								<input type="number" step="0.01" class="form-control"
									name="pret" min="0" required><label>Preț (RON)</label>
							</div>
						</div>
					</div>
					<div class="form-floating mb-3">
						<input type="number" class="form-control" name="stoc" min="0"
							required><label>Stoc</label>
					</div>
					<div class="form-floating mb-4">
						<textarea class="form-control" name="descriere"
							style="height: 100px"></textarea>
						<label>Descriere</label>
					</div>
					<div class="d-grid gap-2">
						<button type="submit" class="btn btn-success btn-lg">Adaugă</button>
						<a href="produse.jsp" class="btn btn-outline-secondary">Anulează</a>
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