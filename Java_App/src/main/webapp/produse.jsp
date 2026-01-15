<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Gestiune Produse</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/style.css">
<script>
    (function() {
        const savedTheme = localStorage.getItem('theme');
        const systemPrefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
        if (savedTheme === 'dark' || (!savedTheme && systemPrefersDark)) {
            document.documentElement.classList.add('dark-mode');
        }
    })();
</script>
<script src="js/main.js"></script>
</head>
<body>

	<jsp:include page="navbar.jsp" />
	<div style="height: 100px;"></div>

	<div class="container">
		<form action="delete_produs_multiple.jsp" method="POST"
			onsubmit="return confirm('Sigur vrei să ștergi produsele selectate?');">

			<div
				class="d-flex justify-content-between align-items-center sticky-action-bar">
				<div>
					<h2 class="fw-bold text-dark mb-0">Inventar Produse</h2>
					<p class="text-muted small mb-0">Gestionează stocul și
						prețurile</p>
				</div>
				<div>
					<button type="submit"
						class="btn btn-danger btn-round px-4 py-2 shadow-sm me-2">
						<i class="fas fa-trash-alt me-2"></i>Șterge Selectate
					</button>
					<a href="add_produs.jsp"
						class="btn btn-success btn-round px-4 py-2 shadow-sm"> <i
						class="fas fa-box-open me-2"></i>Produs Nou
					</a>
				</div>
			</div>

			<div class="card main-card p-3">
				<div class="table-responsive">
					<table class="table table-hover align-middle mb-0">
						<thead class="table-light">
							<tr class="text-uppercase small text-secondary">
								<th class="text-center" style="width: 50px;"><input
									type="checkbox" class="form-check-input" onClick="toggle(this)"></th>
								<th>ID</th>
								<th>Produs</th>
								<th>Categorie</th>
								<th>Preț</th>
								<th style="min-width: 160px;">Status Stoc</th>
								<th class="text-center">Acțiuni</th>
							</tr>
						</thead>
						<tbody>
							<%
							try {
								if (conn != null) {
									stmt = conn.createStatement();
									rs = stmt.executeQuery("SELECT * FROM produse");
									while (rs.next()) {
								int id = rs.getInt("id_produs");
								String denumire = rs.getString("denumire");
								String categorie = rs.getString("categorie");
								double pret = rs.getDouble("pret");
								int stoc = rs.getInt("stoc");

								// Logica bara progres
								String stocColor = "success";
								int progressWidth = (stoc > 50) ? 100 : (stoc * 2);

								if (stoc == 0) {
									stocColor = "danger";
									progressWidth = 100; 
								} else if (stoc < 10) {
									stocColor = "warning";
								}
							%>
							<tr>
								<td class="text-center"><input type="checkbox"
									class="form-check-input" name="selectedIds" value="<%=id%>"></td>
								<td><span class="badge bg-secondary">#<%=id%></span></td>
								<td>
									<div class="d-flex align-items-center">
										<div class="icon-square bg-primary bg-opacity-10 text-primary">
											<i class="fas fa-box"></i>
										</div>
										<div>
											<span class="table-title text-dark"><%=denumire%></span>
										</div>
									</div>
								</td>
								<td><span
									class="badge bg-primary text-primary bg-opacity-10 border border-primary px-3 py-2 rounded-pill"><%=categorie%></span></td>
								<td><div class="fw-bold text-dark"><%=pret%>
										<small class="text-muted">RON</small>
									</div></td>
								
								<td>
									<div class="d-flex flex-column justify-content-center" style="max-width: 140px;">
										<div class="d-flex justify-content-between mb-1">
											<span class="fw-bold text-dark" style="font-size: 0.9rem;">
												<%=stoc%> <small class="text-muted fw-normal" style="font-size: 0.75rem;">buc</small>
											</span>
										</div>
										<div class="progress" style="height: 4px; border-radius: 10px; background-color: rgba(0,0,0,0.05);">
											<div class="progress-bar bg-<%=stocColor%>" role="progressbar" 
												 style="width: <%=progressWidth%>%; border-radius: 10px;"></div>
										</div>
									</div>
								</td>

								<td class="text-center"><a
									href="edit_produs.jsp?id=<%=id%>"
									class="btn btn-outline-primary btn-sm rounded-circle"
									style="width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center;">
										<i class="fas fa-pen" style="font-size: 12px;"></i>
								</a></td>
							</tr>
							<%
							}
							}
							} catch (Exception e) {
							out.println(e.getMessage());
							} finally {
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
</body>
</html>