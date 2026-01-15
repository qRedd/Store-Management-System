<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>TechShop - Panou de Control</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <script src="js/main.js"></script>
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <%
    int nrClienti = 0, nrProduse = 0, nrComenzi = 0;
    try {
        if (conn != null) {
            stmt = conn.createStatement();
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM clienti");
            if (rs.next()) nrClienti = rs.getInt(1);
            rs.close();
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM produse");
            if (rs.next()) nrProduse = rs.getInt(1);
            rs.close();
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM comenzi");
            if (rs.next()) nrComenzi = rs.getInt(1);
            rs.close();
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
    %>

    <div class="container">
        <div class="hero-container">
            <h1 class="welcome-title">Bine ai revenit!</h1>
            <p class="welcome-subtitle">Selectează o categorie de mai jos pentru a gestiona baza de date a magazinului.</p>
        </div>

        <div class="row g-4 justify-content-center pb-5">
            
            <div class="col-md-4">
                <a href="clienti.jsp" class="dash-card card-blue"> 
                    <span class="card-body d-block"> 
                        <span class="d-flex justify-content-between"> 
                            <span class="icon-box"><i class="fas fa-users"></i></span> 
                            <span class="badge bg-light text-dark align-self-start">Gestionează</span>
                        </span> 
                        <span class="h3 card-count d-block"><%=nrClienti%></span> 
                        <span class="card-title d-block">Clienți Înregistrați</span> 
                        <span class="card-desc d-block">Vezi lista completă, adaugă sau modifică datele clienților.</span> 
                        <i class="fas fa-arrow-right go-icon"></i>
                    </span>
                </a>
            </div>
            
            <div class="col-md-4">
                <a href="produse.jsp" class="dash-card card-green"> 
                    <span class="card-body d-block"> 
                        <span class="d-flex justify-content-between"> 
                            <span class="icon-box"><i class="fas fa-boxes"></i></span> 
                            <span class="badge bg-light text-dark align-self-start">Inventar</span>
                        </span> 
                        <span class="h3 card-count d-block"><%=nrProduse%></span> 
                        <span class="card-title d-block">Tipuri de Produse</span> 
                        <span class="card-desc d-block">Administrează prețurile, stocurile și categoriile de produse.</span> 
                        <i class="fas fa-arrow-right go-icon"></i>
                    </span>
                </a>
            </div>
            
            <div class="col-md-4">
                <a href="comenzi.jsp" class="dash-card card-purple"> 
                    <span class="card-body d-block"> 
                        <span class="d-flex justify-content-between"> 
                            <span class="icon-box"><i class="fas fa-shopping-cart"></i></span> 
                            <span class="badge bg-light text-dark align-self-start">Vânzări</span>
                        </span> 
                        <span class="h3 card-count d-block"><%=nrComenzi%></span> 
                        <span class="card-title d-block">Comenzi Plasate</span> 
                        <span class="card-desc d-block">Urmărește statusul comenzilor și istoricul tranzacțiilor.</span> 
                        <i class="fas fa-arrow-right go-icon"></i>
                    </span>
                </a>
            </div>
            
        </div>
        <div class="text-center text-muted small pb-4">&copy; 2025 TechShop Admin System</div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>