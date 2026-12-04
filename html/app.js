const card = document.getElementById('roll-card');
const playerName = document.getElementById('player-name');
const rollNumber = document.getElementById('roll-number');
const caption = document.getElementById('roll-caption');

let hideTimer = null;

window.addEventListener('message', (event) => {
    const data = event.data;
    if (!data || data.action !== 'show') return;

    playerName.textContent = data.player || 'Unknown player';
    rollNumber.textContent = String(data.roll);
    caption.textContent = `${data.player || 'Player'} rolled a 20-sided die`;

    card.classList.remove('hidden');
    requestAnimationFrame(() => card.classList.add('visible'));

    if (hideTimer) clearTimeout(hideTimer);
    hideTimer = setTimeout(() => {
        card.classList.remove('visible');
        setTimeout(() => card.classList.add('hidden'), 250);
    }, Math.max(1500, Number(data.duration) || 5000));
});
