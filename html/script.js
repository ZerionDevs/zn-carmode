window.addEventListener('message', function(event) {
    const data = event.data;
    const ui = document.getElementById('carmode-ui');
    const modeText = document.getElementById('mode-text');
    const shiftText = document.getElementById('shift-text');
    const notifyBox = document.getElementById('notify-box');

    if (data.action === 'toggle') {
        if (data.visible) {
            ui.classList.remove('hidden');
        } else {
            ui.classList.add('hidden');
        }
    }

    if (data.action === 'updateMode') {
        modeText.textContent = data.mode === 'drift' ? 'Drift' : 'Normal';
        shiftText.textContent = data.mode === 'drift' ? 'Active' : 'Disabled';
        updateSelection(data.mode);
    }

    if (data.action === 'notify') {
        notifyBox.textContent = data.text;
        notifyBox.classList.remove('hidden');
        setTimeout(() => {
            notifyBox.classList.add('hidden');
        }, 4000);
    }
});

function updateSelection(mode) {
    const normalBtn = document.getElementById('mode-normal');
    const driftBtn = document.getElementById('mode-drift');

    if (mode === 'drift') {
        normalBtn.classList.remove('active');
        driftBtn.classList.add('active');
    } else {
        normalBtn.classList.add('active');
        driftBtn.classList.remove('active');
    }
}

window.onload = function() {
    const modeText = document.getElementById('mode-text');
    const shiftText = document.getElementById('shift-text');

    document.getElementById('close-btn').addEventListener('click', function() {
        fetch('https://carmode-ZerionDevelopment/close', { method: 'POST' }).then(() => {});
    });

    document.querySelectorAll('.mode-btn').forEach(function(button) {
        button.addEventListener('click', function() {
            const selectedMode = button.dataset.mode;
            if (!selectedMode) {
                return;
            }

            fetch('https://carmode-ZerionDevelopment/setMode', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ mode: selectedMode })
            }).then(() => {
                updateSelection(selectedMode);
                modeText.textContent = selectedMode === 'drift' ? 'Drift' : 'Normal';
                shiftText.textContent = selectedMode === 'drift' ? 'Active' : 'Disabled';
                fetch('https://carmode-ZerionDevelopment/close', { method: 'POST' }).then(() => {});
            });
        });
    });
};
