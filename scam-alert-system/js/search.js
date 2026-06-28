// ===============================
// DUMMY SCAM DATABASE
// ===============================

const scamData = [
    {
        company: "XYZ Consultancy",
        phone: "9876543210",
        email: "hr@xyzjobs.com",
        type: "Fake Job Offer",
        status: "Reported Scam"
    },
    {
        company: "Future Career Pvt Ltd",
        phone: "9123456789",
        email: "career@gmail.com",
        type: "Registration Fee Scam",
        status: "Pending Verification"
    },
    {
        company: "ABC Technologies",
        phone: "9988776655",
        email: "jobs@abctech.com",
        type: "Interview Scam",
        status: "Reported Scam"
    },
    {
        company: "Dream Jobs",
        phone: "9001122334",
        email: "dreamjobs@mail.com",
        type: "Email Scam",
        status: "Reported Scam"
    },
    {
        company: "Prime HR",
        phone: "9011223344",
        email: "hr@primejobs.com",
        type: "WhatsApp Scam",
        status: "Pending Verification"
    }
];

// ===============================
// HTML ELEMENTS
// ===============================

const searchInput = document.getElementById("searchInput");
const searchBtn = document.getElementById("searchBtn");
const resultContainer = document.getElementById("resultContainer");

// ===============================
// SEARCH FUNCTION
// ===============================

function searchScam() {

    const keyword = searchInput.value.trim().toLowerCase();

    resultContainer.innerHTML = "";

    const results = scamData.filter(item =>

        item.company.toLowerCase().includes(keyword) ||

        item.phone.includes(keyword) ||

        item.email.toLowerCase().includes(keyword)

    );

    if(results.length === 0){

        resultContainer.innerHTML = `

        <div class="result-card">

            <div class="details">

                <h3>No Results Found</h3>

                <p>No scam reports found for this company, phone number or email.</p>

            </div>

        </div>

        `;

        return;
    }

    results.forEach(item=>{

        const badge = item.status === "Reported Scam"

        ? `<span class="danger">⚠ Reported Scam</span>`

        : `<span class="warning">Pending Verification</span>`;

        resultContainer.innerHTML += `

        <div class="result-card">

            <div class="icon">

                <i class="fa-solid fa-building"></i>

            </div>

            <div class="details">

                <h3>${item.company}</h3>

                <p><strong>Phone:</strong> ${item.phone}</p>

                <p><strong>Email:</strong> ${item.email}</p>

                <p><strong>Type:</strong> ${item.type}</p>

                ${badge}

            </div>

        </div>

        `;

    });

}

// ===============================
// EVENTS
// ===============================

searchBtn.addEventListener("click", searchScam);

searchInput.addEventListener("keyup", function(event){

    if(event.key === "Enter"){

        searchScam();

    }

});