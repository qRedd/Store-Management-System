
// 1. INITIALIZARE TEMA (Default Dark Mode)
(function() {
    const savedTheme = localStorage.getItem('theme');

    // Daca utilizatorul a ales 'dark' SAU nu a ales nimic (e la prima vizita) -> Activam Dark Mode
    // Astfel, 'light' se activeaza doar daca e explicit salvat in localStorage
    if (savedTheme === 'dark' || !savedTheme) {
        document.documentElement.classList.add('dark-mode');
    }
})();

// Restul codului ramane neschimbat (toggleDarkMode, etc.)...
// 2. TOGGLE DARK MODE (Cu animatie controlata)
function toggleDarkMode() {
    // A. Activam tranzitia lina (doar la click)
    document.documentElement.classList.add('transition-active');

    // B. Schimbam tema
    document.documentElement.classList.toggle('dark-mode');

    // C. Salvam preferinta
    const isDark = document.documentElement.classList.contains('dark-mode');
    localStorage.setItem('theme', isDark ? 'dark' : 'light');

    // D. Actualizam iconita
    updateThemeIcon(isDark);

    // E. Oprim clasa de animatie dupa 400ms (cat dureaza tranzitia CSS)
    // Astfel, la refresh, pagina se incarca instant fara efecte nedorite
    setTimeout(() => {
        document.documentElement.classList.remove('transition-active');
    }, 400);
}

// 3. GESTIONARE CHECKBOX-URI & HIGHLIGHT RANDURI (UX Upgrade)
function toggle(source) {
    // Selectam toate checkbox-urile din tabel
    const checkboxes = document.getElementsByName('selectedIds');

    for (let i = 0;i < checkboxes.length;i++) {
        // Le bifam/debifam pe toate
        checkboxes[i].checked = source.checked;

        // UX: Evidentiem randul selectat
        highlightRow(checkboxes[i]);
    }
}

// Functie auxiliara pentru a adauga clasa de highlight pe rand (TR)
// Aceasta trebuie apelata si cand se da click manual pe un singur checkbox
function highlightRow(checkbox) {
    // Gasim elementul TR parinte (checkbox -> td -> tr)
    const row = checkbox.closest('tr');
    if (row) {
        if (checkbox.checked) {
            row.classList.add('table-active'); // Clasa Bootstrap pentru highlight
        } else {
            row.classList.remove('table-active');
        }
    }
}

// 4. UPDATE ICONITA (Soare/Luna)
function updateThemeIcon(isDark) {
    const icon = document.getElementById('theme-icon');
    if (icon) {
        if (isDark) {
            icon.classList.remove('fa-moon');
            icon.classList.add('fa-sun');
        } else {
            icon.classList.remove('fa-sun');
            icon.classList.add('fa-moon');
        }
    }
}

// 5. SALUT DINAMIC (Doar pe Index)
function setGreeting() {
    const titleElement = document.querySelector('.welcome-title');
    // Rulam doar daca exista titlul (suntem pe index.jsp)
    if (titleElement && titleElement.innerText.includes("Bine ai revenit")) {
        const hour = new Date().getHours();
        let greeting = "Bine ai revenit!";

        if (hour >= 5 && hour < 12) greeting = "Bună dimineața!";
        else if (hour >= 12 && hour < 18) greeting = "Bună ziua!";
        else if (hour >= 18 && hour < 22) greeting = "Bună seara!";

        titleElement.innerText = greeting;
    }
}

// 6. INITIALIZARE LA INCARCAREA DOM-ULUI
window.addEventListener('DOMContentLoaded', () => {
    // A. Setam iconita corecta
    const isDark = document.documentElement.classList.contains('dark-mode');
    updateThemeIcon(isDark);

    // B. Setam salutul (daca e cazul)
    setGreeting();

    // C. Adaugam ascultatori pentru checkbox-urile individuale
    // Ca sa se lumineze randul si cand dai click manual pe unul singur
    const checkboxes = document.getElementsByName('selectedIds');
    checkboxes.forEach(box => {
        box.addEventListener('change', function() {
            highlightRow(this);
        });
    });
});