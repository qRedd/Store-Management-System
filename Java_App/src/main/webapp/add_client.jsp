<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>
<%
String mesaj = "";
if (request.getMethod().equalsIgnoreCase("POST")) {
	try {
		String sql = "INSERT INTO clienti (nume, prenume, email, telefon, adresa) VALUES (?, ?, ?, ?, ?)";
		PreparedStatement pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, request.getParameter("nume"));
		pstmt.setString(2, request.getParameter("prenume"));
		pstmt.setString(3, request.getParameter("email"));
		pstmt.setString(4, request.getParameter("telefon"));
		pstmt.setString(5, request.getParameter("adresa"));
		pstmt.executeUpdate();
		pstmt.close(); // Inchidem statement

		// CRITIC: Inchidem conexiunea inainte de redirect
		if (conn != null)
	conn.close();

		response.sendRedirect("clienti.jsp");
		return;
	} catch (Exception e) {
		mesaj = "Eroare: " + e.getMessage();
	}
}
%>
<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Client Nou</title>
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
			<div class="form-header header-blue">
				<h4 class="mb-0">
					<i class="fas fa-user-plus me-2"></i>Client Nou
				</h4>
			</div>
			<div class="card-body p-4">
				<%
				if (mesaj.length() > 0) {
				%>
				<div class="alert alert-danger"><%=mesaj%></div>
				<%
				}
				%>
				<form method="post" action="add_client.jsp">
					<div class="row g-2 mb-3">
						<div class="col-md-6">
							<div class="form-floating">
								<input type="text" class="form-control" name="nume" required><label>Nume</label>
							</div>
						</div>
						<div class="col-md-6">
							<div class="form-floating">
								<input type="text" class="form-control" name="prenume" required><label>Prenume</label>
							</div>
						</div>
					</div>
					<div class="form-floating mb-3">
						<input type="email" class="form-control" name="email" required><label>Email</label>
					</div>
					<div class="form-floating mb-3">
						<input type="text" class="form-control" name="telefon"><label>Telefon</label>
					</div>
					<div class="form-floating mb-4">
						<input type="text" class="form-control" name="adresa"><label>Adresa</label>
					</div>
					<div class="d-grid gap-2">
						<button type="submit" class="btn btn-primary btn-lg">Salvează
							Clientul</button>
						<a href="clienti.jsp" class="btn btn-outline-secondary">Anulează</a>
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