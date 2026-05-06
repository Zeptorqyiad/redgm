const gridContainer = document.querySelector('.steps__list');
const gridItems = Array.from(gridContainer.children);
const pattern = [true, true, false, false, true, true];

let newGridItems = [];
let patternIndex = 0;
let itemCount = 0;

gridItems.forEach((item, index) => {
    if (pattern[patternIndex]) {
        newGridItems.push(item);
        itemCount++;
    }
    else {
        const emptyItem = document.createElement('li');
        emptyItem.classList.add('steps-card', 'steps-card-plug');
        newGridItems.push(emptyItem);
    }
    patternIndex = (patternIndex + 1) % pattern.length;
});

newGridItems.forEach((item, index) => {
    if (!gridItems.includes(item)) {
        gridContainer.insertBefore(item, gridContainer.children[index]);
    }
});