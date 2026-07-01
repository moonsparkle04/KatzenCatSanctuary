/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

/*document.addEventListener('DOMContentLoaded', () => {
    const surrenderForm = document.querySelector('form[action="surrendering"]');

    if (surrenderForm) {
        surrenderForm.addEventListener('submit', (e) => {
            // 1. Character Limit Check for Textareas
            const reasonField = document.querySelector('textarea[name="reason"]');
            if (reasonField.value.length < 20) {
                alert("Please provide a more detailed reason for surrender (minimum 20 characters).");
                reasonField.focus();
                e.preventDefault();
                return;
            }

            // 2. Phone Number Formatting/Validation
            const phoneField = document.querySelector('input[name="phoneNumber"]');
            const phoneRegex = /^\d{10,11}$/; // Simple check for 10-11 digits
            if (!phoneRegex.test(phoneField.value.replace(/\D/g, ''))) {
                alert("Please enter a valid phone number.");
                phoneField.focus();
                e.preventDefault();
                return;
            }

            // 3. Visual Feedback on Submit
            const submitBtn = document.querySelector('.submit-btn');
            submitBtn.disabled = true;
            submitBtn.textContent = "Processing Application...";
        });

        // 4. Dynamic Field Highlighting (Matching the UI in screenshot 3)
        const inputs = surrenderForm.querySelectorAll('input, select, textarea');
        inputs.forEach(input => {
            input.addEventListener('focus', () => {
                input.parentElement.style.transition = '0.3s';
                // Highlight the group container slightly if desired
            });
        });
    }
});*/
document.getElementById("surrenderingServlet").addEventListener("submit", async function(e) {
    e.preventDefault();

    const reason = document.getElementById("reason").value.trim();
    const healthCondition = document.getElementById("healthCondition").value.trim();
    const catBehavior = document.getElementById("catBehavior").value.trim();
    const vaccineStatus = document.getElementById("vaccineStatus").value;
    const spayedNeutered = document.getElementById("spayedNeutered").value;
    const address = document.getElementById("address").value;
    const phoneNumber = document.getElementById("phoneNumber").value;
    const emergencyPhone = document.getElementById("emergencyPhone").value;
    const catName = document.getElementById("catName").value;
    const catAge = document.getElementById("catAge").value;
    const breed = document.getElementById("breed").value;
    const gender = document.getElementById("gender").value;
    
    if (password !== confirmPassword) {
        document.getElementById("message").textContent = "Passwords do not match!";
        return;
    }

    const result = await response.json();
    document.getElementById("message").textContent = result.message;

    if(result.success){
        document.getElementById("surrendering").reset();
    }
});

document.addEventListener('DOMContentLoaded', () => {
    const navLinks = document.querySelectorAll('#mainNav a');
    
    navLinks.forEach(link => {
        link.addEventListener('click', function() {
            navLinks.forEach(l => l.classList.remove('active'));
            this.classList.add('active');
        });
    });
});

function toggleDetails(card) {
    const details = card.querySelector(".full-details");
    details.classList.toggle("hidden");
}

document.querySelectorAll('.app-card').forEach(card => {
            card.addEventListener('click', function(e) {
                if (!e.target.closest('button') && !e.target.closest('form')) {
                    const details = card.querySelector('.full-details');
                    details.classList.toggle('hidden');
                }
            });
        });


// 1. Prevents the browser from opening the file when dragged over
function handleDragOver(event) {
    event.preventDefault();
    event.currentTarget.classList.add("drop-zone--over");
}

// 2. Removes the highlight when the mouse leaves the box
function handleDragLeave(event) {
    event.currentTarget.classList.remove("drop-zone--over");
}

// 3. Handles the actual drop
function handleDrop(event) {
    event.preventDefault();
    event.currentTarget.classList.remove("drop-zone--over");

    const input = document.getElementById('healthImageInput');
    const files = event.dataTransfer.files;

    if (files.length > 0) {
        // Assign the dropped file to the hidden input
        input.files = files;
        // Trigger the preview function we wrote earlier
        previewFile(input);
    }
}
