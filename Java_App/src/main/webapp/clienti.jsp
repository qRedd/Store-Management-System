<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gestionare Clienți - TechShop</title>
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
	<div style="height: 100px;"></div>

	<div class="container">
		<form action="delete_multiple.jsp" method="POST"
			onsubmit="return confirm('Sigur vrei să ștergi rândurile selectate?');">

			<div
				class="d-flex justify-content-between align-items-center sticky-action-bar">
				<div>
					<h2 class="fw-bold text-dark mb-0">Gestionare Clienți</h2>
					<p class="text-muted small mb-0">Vizualizează și editează baza
						de date</p>
				</div>
				<div>
					<button type="submit"
						class="btn btn-danger btn-round px-4 py-2 shadow-sm me-2">
						<i class="fas fa-trash-alt me-2"></i>Șterge Selectate
					</button>
					<a href="add_client.jsp"
						class="btn btn-success btn-round px-4 py-2 shadow-sm"> <i
						class="fas fa-user-plus me-2"></i>Client Nou
					</a>
				</div>
			</div>

			<div class="card main-card p-3">
				<div class="table-responsive">
					<table class="table table-hover align-middle mb-0">
						<thead class="table-light">
							<tr>
								<th class="text-center" style="width: 50px;"><input
									type="checkbox" class="form-check-input" onClick="toggle(this)"></th>
								<th>ID</th>
								<th>Nume &amp; Prenume</th>
								<th>Contact</th>
								<th class="text-center">Acțiuni</th>
							</tr>
						</thead>
						<tbody>
							<%
							try {
								if (conn != null) {
									stmt = conn.createStatement();
									rs = stmt.executeQuery("SELECT * FROM clienti");
									while (rs.next()) {
								int id = rs.getInt("id_client");
							%>
							<tr>
								<td class="text-center"><input type="checkbox"
									class="form-check-input" name="selectedIds" value="<%=id%>"></td>
								<td><span class="badge bg-secondary">#<%=id%></span></td>
								<td>
									<div class="d-flex align-items-center">
										<div class="avatar-circle">
											<i class="fas fa-user"></i>
										</div>
										<div>
											<span class="fw-bold d-block text-dark"><%=rs.getString("nume")%>
												<%=rs.getString("prenume")%></span> <span
												class="small text-muted">Client</span>
										</div>
									</div>
								</td>
								<td>
									<div class="d-flex flex-column gap-1">
										<span class="text-muted small"><i
											class="fas fa-envelope me-2 text-primary opacity-75"></i><%=rs.getString("email")%></span>
										<span class="text-muted small"><i
											class="fas fa-phone me-2 text-success opacity-75"></i><%=rs.getString("telefon")%></span>
									</div>
								</td>
								<td class="text-center"><a
									href="edit_client.jsp?id=<%=id%>"
									class="btn btn-sm btn-soft-primary shadow-sm px-3"> <i
										class="fas fa-user-edit me-1"></i> Editează
								</a></td>
							</tr>
							<%
							}
							}
							} catch (Exception e) {
							out.println("<tr><td colspan='5'>Eroare: " + e.getMessage() + "</td></tr>");
							} finally {
							if (rs != null)
							rs.close();
							if (stmt != null)
							stmt.close();
							if (conn != null)
							conn.close();
							}
							%>
						</tbody>
					</table>
				</div>
			</div>
		</form>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>