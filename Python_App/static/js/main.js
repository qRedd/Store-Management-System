document.addEventListener('DOMContentLoaded', function() {
    
    // 1. Animatie intrare randuri tabel (Codul tau - e foarte bun)
    const rows = document.querySelectorAll('tbody tr');
    rows.forEach((row, index) => {
        row.style.opacity = '0';
        row.style.transform = 'translateY(10px)';
        row.style.transition = 'all 0.4s ease';
        
        setTimeout(() => {
            row.style.opacity = '1';
            row.style.transform = 'translateY(0)';
        }, 50 * index);
    });

    // Initializam starea butoanelor la incarcare (in caz de refresh/back)
    toggleDeleteButton();
});

// 2. Logica Select All
function toggleAll(source) {
    const checkboxes = document.querySelectorAll('.row-checkbox');
    checkboxes.forEach(cb => cb.checked = source.checked);
    toggleDeleteButton(); // Actualizam interfata
}

// 3. LOGICA UI: BARA PLUTITOARE + BUTON SUPERIOR
function toggleDeleteButton() {
    const checkboxes = document.querySelectorAll('.row-checkbox:checked');
    const count = checkboxes.length;

    // Elemente UI
    const floatingBar = document.getElementById('floating-bar');
    const countSpan = document.getElementById('selection-count');
    const topDeleteBtn = document.getElementById('btn-delete-selected'); // Butonul de sus

    // Actualizam textul
    if (countSpan) countSpan.textContent = count;
    
    if (count > 0) {
        // A. Afisam Bara Plutitoare
        if (floatingBar) floatingBar.classList.add('active');
        
        // B. Afisam Butonul de sus (FIX: Asta lipsea)
        if (topDeleteBtn) {
            topDeleteBtn.style.visibility = 'visible';
            topDeleteBtn.style.opacity = '1';
            topDeleteBtn.style.transform = 'translateY(0)';
        }
    } else {
        // A. Ascundem Bara Plutitoare
        if (floatingBar) floatingBar.classList.remove('active');
        
        // B. Ascundem Butonul de sus
        if (topDeleteBtn) {
            topDeleteBtn.style.visibility = 'hidden';
            topDeleteBtn.style.opacity = '0';
            topDeleteBtn.style.transform = 'translateY(-10px)';
        }
    }
}

// 4. Confirmare si Submit
function confirmBulkDelete() {
    const count = document.querySelectorAll('.row-checkbox:checked').length;
    if (count === 0) return;

    if (confirm(`⚠️ Ștergere Multiplă\n\nEști sigur că vrei să ștergi cele ${count} elemente selectate?\nAcțiunea este ireversibilă, iar stocurile (dacă e cazul) vor fi recalculate!`)) {
        document.getElementById('form-bulk-delete').submit();
    }
}