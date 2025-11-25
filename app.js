// ==================== APP STATE ====================
let currentLines = [];
let currentChangingLines = [];
let currentLineIndex = 0;
let currentHexagramIndex = null;

// ==================== SCREEN NAVIGATION ====================
function showScreen(screenId) {
    const screens = document.querySelectorAll('.screen');
    screens.forEach(screen => {
        screen.classList.remove('active', 'sliding-out');
    });

    const targetScreen = document.getElementById(screenId);
    if (targetScreen) {
        targetScreen.classList.add('active');
    }
}

// ==================== I CHING LOGIC ====================
function flipCoin() {
    return Math.random() < 0.5 ? 2 : 3; // 2 = tails (yin), 3 = heads (yang)
}

function generateLine() {
    const tosses = [flipCoin(), flipCoin(), flipCoin()];
    const lineValue = tosses.reduce((a, b) => a + b, 0);

    // Determine line type based on sum
    if (lineValue === 6) {
        return { symbol: '⚋', type: 'changing_yin', isChanging: true };
    } else if (lineValue === 7) {
        return { symbol: '⚊', type: 'unchanging_yang', isChanging: false };
    } else if (lineValue === 8) {
        return { symbol: '⚋', type: 'unchanging_yin', isChanging: false };
    } else if (lineValue === 9) {
        return { symbol: '⚊', type: 'changing_yang', isChanging: true };
    }
}

function hexagramToIndex(lines) {
    // Convert lines to binary (⚊ = 1, ⚋ = 0) from bottom to top
    const binary = lines.map(line => line.symbol === '⚊' ? '1' : '0').reverse().join('');
    return parseInt(binary, 2) + 1; // I Ching hexagrams are numbered 1-64
}

// ==================== COIN ANIMATION ====================
function animateCoins() {
    const coins = document.querySelectorAll('.coin');
    const tosses = [flipCoin(), flipCoin(), flipCoin()];

    coins.forEach((coin, index) => {
        coin.classList.add('flipping');

        setTimeout(() => {
            coin.classList.remove('flipping');
            if (tosses[index] === 3) {
                coin.classList.add('heads');
            } else {
                coin.classList.remove('heads');
            }
        }, 600);
    });

    return tosses;
}

function addLineToHexagram(lineData) {
    const linesContainer = document.getElementById('linesContainer');
    const lineDiv = document.createElement('div');
    lineDiv.className = 'hexagram-line';

    if (lineData.symbol === '⚋') {
        lineDiv.classList.add('broken');
    }

    if (lineData.isChanging) {
        lineDiv.classList.add('changing');
    }

    linesContainer.appendChild(lineDiv);
}

// ==================== CASTING PROCESS ====================
function startCasting() {
    currentLines = [];
    currentChangingLines = [];
    currentLineIndex = 0;

    document.getElementById('linesContainer').innerHTML = '';
    updateLineCount();
    showScreen('castingScreen');
}

function updateLineCount() {
    document.getElementById('currentLine').textContent = currentLineIndex + 1;
}

function flipCoinsForLine() {
    if (currentLineIndex >= 6) {
        return;
    }

    const flipBtn = document.getElementById('flipCoinsBtn');
    flipBtn.disabled = true;

    // Animate coins
    animateCoins();

    setTimeout(() => {
        // Generate line
        const lineData = generateLine();
        currentLines.push(lineData);

        if (lineData.isChanging) {
            currentChangingLines.push(currentLineIndex + 1);
        }

        // Add line to display
        addLineToHexagram(lineData);

        currentLineIndex++;
        updateLineCount();

        flipBtn.disabled = false;

        // If all 6 lines are cast, show result
        if (currentLineIndex >= 6) {
            setTimeout(() => {
                showResult();
            }, 800);
        }
    }, 700);
}

function showResult() {
    currentHexagramIndex = hexagramToIndex(currentLines);
    const hexagramData = getHexagramData(currentHexagramIndex);

    // Update result screen
    document.getElementById('hexagramNumber').textContent = `#${currentHexagramIndex}`;
    document.getElementById('hexagramTitle').textContent = hexagramData.title;
    document.getElementById('hexagramQuote').textContent = hexagramData.quote;

    // Set image
    const imagePath = getHexagramImagePath(currentHexagramIndex);
    console.log('Loading hexagram', currentHexagramIndex, 'from path:', imagePath);
    document.getElementById('hexagramImage').src = imagePath;

    // Show changing lines if any
    if (currentChangingLines.length > 0) {
        document.getElementById('changingLinesDiv').style.display = 'block';
        document.getElementById('changingLinesText').textContent =
            `Lines ${currentChangingLines.join(', ')} are changing`;
    } else {
        document.getElementById('changingLinesDiv').style.display = 'none';
    }

    showScreen('resultScreen');
}

// ==================== BROWSE HEXAGRAMS ====================
function populateHexagramsGrid() {
    const grid = document.getElementById('hexagramsGrid');
    grid.innerHTML = '';

    HEXAGRAM_DATA.forEach(hexagram => {
        const card = document.createElement('div');
        card.className = 'hexagram-card';

        // Get image path
        const imagePath = getHexagramImagePath(hexagram.index);

        card.innerHTML = `
            <div class="card-thumb">
                <img src="${imagePath}" alt="${hexagram.title}" loading="lazy">
            </div>
            <div class="number">#${hexagram.index}</div>
            <div class="title">${hexagram.title}</div>
        `;

        card.addEventListener('click', () => {
            showHexagramDetail(hexagram.index);
        });

        grid.appendChild(card);
    });
}

function showHexagramDetail(index) {
    const hexagramData = getHexagramData(index);

    document.getElementById('detailHexagramNumber').textContent = `#${index}`;
    document.getElementById('detailHexagramTitle').textContent = hexagramData.title;
    document.getElementById('detailHexagramQuote').textContent = hexagramData.quote;

    const imagePath = getHexagramImagePath(index);
    document.getElementById('detailHexagramImage').src = imagePath;

    showScreen('detailScreen');
}

function filterHexagrams(searchTerm) {
    const cards = document.querySelectorAll('.hexagram-card');
    const lowerSearch = searchTerm.toLowerCase();

    cards.forEach(card => {
        const title = card.querySelector('.title').textContent.toLowerCase();
        const number = card.querySelector('.number').textContent.toLowerCase();

        if (title.includes(lowerSearch) || number.includes(lowerSearch)) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
}

// ==================== EVENT LISTENERS ====================
document.addEventListener('DOMContentLoaded', () => {
    // Home screen buttons
    document.getElementById('castBtn').addEventListener('click', startCasting);
    document.getElementById('browseBtn').addEventListener('click', () => {
        populateHexagramsGrid();
        showScreen('browseScreen');
    });

    // Casting screen
    document.getElementById('flipCoinsBtn').addEventListener('click', flipCoinsForLine);
    document.getElementById('backFromCasting').addEventListener('click', () => {
        showScreen('homeScreen');
    });

    // Result screen
    document.getElementById('castAgainBtn').addEventListener('click', startCasting);
    document.getElementById('backFromResult').addEventListener('click', () => {
        showScreen('homeScreen');
    });

    // Browse screen
    document.getElementById('backFromBrowse').addEventListener('click', () => {
        showScreen('homeScreen');
    });

    document.getElementById('searchInput').addEventListener('input', (e) => {
        filterHexagrams(e.target.value);
    });

    // Detail screen
    document.getElementById('backFromDetail').addEventListener('click', () => {
        showScreen('browseScreen');
    });

    // Initialize
    console.log('I Ching Oracle initialized');
});

// ==================== SERVICE WORKER REGISTRATION ====================
if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
        navigator.serviceWorker.register('/service-worker.js')
            .then(registration => {
                console.log('Service Worker registered:', registration);
            })
            .catch(error => {
                console.log('Service Worker registration failed:', error);
            });
    });
}
