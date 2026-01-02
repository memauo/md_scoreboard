window.onload = function() {
    const container = document.getElementById("c");

    window.addEventListener('message', function(event) {
        const data = event.data;

        if(data.action === "up") {
            container.scrollBy({ top: -500, behavior: 'smooth' });
        }
        if(data.action === "down") {
            container.scrollBy({ top: 500, behavior: 'smooth' });
        }
        if(data.action === "show") {
            document.getElementById("cont").style.display = "block";
        }
        if(data.action === "hide") {
            document.getElementById("cont").style.display = "none";
        }
        if(data.action === "updatePlayers") {
            container.innerHTML = "";
            let pocet = 0
            data.players.forEach(p => {
                container.innerHTML += '<div class="pd"><a class="p">'+p.id+'</a> <a class="num">'+p.name+'</a></div>';
                pocet++
            });
            document.getElementById("poc").innerText = pocet
            document.getElementById("leo").innerText = data.counts.LEO;
            document.getElementById("ems").innerText = data.counts.EMS;
            document.getElementById("mech").innerText = data.counts.Mechanic;
            document.getElementById("res").innerText = data.counts.Restaurant;

        }
    });
};
