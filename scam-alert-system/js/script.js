// ================================
// Sticky Navbar Shadow
// ================================

window.addEventListener("scroll", function () {

    const header = document.querySelector("header");

    if (window.scrollY > 50) {

        header.style.boxShadow = "0 5px 20px rgba(0,0,0,0.3)";

    } else {

        header.style.boxShadow = "none";

    }

});

// ================================
// Smooth Scroll
// ================================

document.querySelectorAll('a[href^="#"]').forEach(anchor => {

    anchor.addEventListener("click", function (e) {

        e.preventDefault();

        const target = document.querySelector(this.getAttribute("href"));

        if(target){

            target.scrollIntoView({

                behavior: "smooth"

            });

        }

    });

});

// ================================
// Counter Animation
// ================================

const counters = document.querySelectorAll(".box h1");

counters.forEach(counter => {

    const updateCounter = () => {

        const target = Number(counter.innerText.replace(/\D/g,''));

        const current = Number(counter.getAttribute("data-count")) || 0;

        const increment = Math.ceil(target / 50);

        if(current < target){

            const value = current + increment;

            counter.setAttribute("data-count", value);

            counter.innerText = value + "+";

            setTimeout(updateCounter,30);

        }else{

            if(counter.innerText.includes("24")){

                counter.innerText="24/7";

            }
            else{

                counter.innerText=target+"+";

            }

        }

    }

    updateCounter();

});