// managerSurrender.js

// Function to update the status via AJAX (using fetch for vanilla JS)
function updateStatus(surrenderID, newStatus, button) {
    fetch('managerSurrenderingApproveRejectServlet', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `id=${surrenderID}&action=${newStatus.toLowerCase()}`
    })
    .then(response => {
        if (!response.ok) throw new Error('Network error: ' + response.status);
        return response.json();  // Changed from .text() to .json() to match servlet's JSON response
    })
    .then(data => {
        if (data.status === 'success') {
            // Update the badge
            const card = button.closest('.app-card');
            const badge = card.querySelector('.status-badge');  // Use class selector for consistency
            badge.textContent = newStatus;
            badge.style.backgroundColor = newStatus === 'APPROVED' ? 'green' : 'red';  // Simple color change

            // Disable buttons to prevent further actions
            card.querySelectorAll('button').forEach(b => b.disabled = true);
        } else {
            alert('Error: ' + data.message);
            // Re-enable buttons on error
            const card = button.closest('.app-card');
            card.querySelectorAll('button').forEach(b => b.disabled = false);
        }
    })
    .catch(error => {
        console.error('Error updating status:', error);
        alert('Failed to update status. Try again.');
        // Re-enable buttons on error
        const card = button.closest('.app-card');
        card.querySelectorAll('button').forEach(b => b.disabled = false);
    });
}

// Function to confirm and then update status
function confirmStatus(surrenderID, newStatus, button) {
    let message = newStatus === 'APPROVED' 
        ? 'Are you sure you want to approve this application?'
        : 'Are you sure you want to reject this application?';

    if (confirm(message)) {
        updateStatus(surrenderID, newStatus, button);
    }
}

// Existing toggleDetails function
// Function to show/hide the extra details (Age, Breed, Health, etc.)
function toggleDetails(card) {
    const details = card.querySelector('.full-details');
    
    // Check if the hidden class exists and toggle it
    if (details.classList.contains('hidden')) {
        details.classList.remove('hidden');
    } else {
        details.classList.add('hidden');
    }
}