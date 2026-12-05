window.addEventListener('message', (event) => {
    if (event.data.action === 'changeChannel') {
        document.getElementById('title').innerText = event.data.title;
    }
});