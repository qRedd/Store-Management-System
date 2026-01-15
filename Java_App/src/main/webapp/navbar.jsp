
<%
String uri = request.getRequestURI();
String pageName = uri.substring(uri.lastIndexOf("/") + 1);
%>
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom fixed-top">
	<div class="container">
		<a class="navbar-brand" href="index.jsp"><i
			class="fas fa-cube me-2 text-info"></i>TECHSHOP</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarNav">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarNav">
			<ul class="navbar-nav ms-auto align-items-center">
				<li class="nav-item"><a
					class="nav-link <%=pageName.equals("clienti.jsp") ? "active" : ""%>"
					href="clienti.jsp">Clienti</a></li>
				<li class="nav-item"><a
					class="nav-link <%=pageName.equals("produse.jsp") ? "active" : ""%>"
					href="produse.jsp">Produse</a></li>
				<li class="nav-item"><a
					class="nav-link <%=pageName.equals("comenzi.jsp") ? "active" : ""%>"
					href="comenzi.jsp">Comenzi</a></li>
				<li class="nav-item ms-3">
					<button onclick="toggleDarkMode()"
						class="btn btn-outline-light btn-sm rounded-circle"
						style="width: 35px; height: 35px;">
						<i id="theme-icon" class="fas fa-moon"></i>
					</button>
				</li>
			</ul>
		</div>
	</div>
</nav>