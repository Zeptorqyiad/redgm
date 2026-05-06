/**
 * Initializes feedback functionality for like buttons on the page.
 * Handles like button clicks, updates like counts, and persists state in localStorage.
 */
function feedbackAction() {
    // Select all like buttons
    const likeButtons = document.querySelectorAll('.btn-like[data-action="like"]');

    likeButtons.forEach(button => {
        // Skip initialized buttons
        if (button.dataset.init === 'true') {
            return;
        }

        // Mark button as initialized
        button.dataset.init = 'true';

        // Get button attributes
        const id = button.id;
        const likeValue = button.querySelector('.btn-like__value');

        // Initial vote state
        let hasLiked = false;

        if (localStorage.getItem(`likes.${id}`)) {
            button.classList.add('active');
            hasLiked = true;
        }

        // Restore count from localStorage or fallback to 0
        const storedCount = localStorage.getItem(`likes.${id}.count`);
        const initialCount = storedCount ? parseInt(storedCount) : 0;
        likeValue.textContent = `${initialCount}`;

        /**
         * Updates the DOM with the provided like count and state.
         * @param {number} count - The like count to display.
         * @param {boolean} isLiked - Whether the button should be active.
         */
        function updateDOM(count, isLiked) {
            likeValue.textContent = `${count}`;
            if (isLiked) {
                button.classList.add('active');
            } else {
                button.classList.remove('active');
            }
        }

        /**
         * Handles click events on the like button.
         * @param {Event} ev - The click event.
         */
        button.addEventListener('click', (ev) => {
            ev.stopPropagation();

            const currentCount = parseInt(likeValue.textContent) || 0;

            if (!hasLiked) {
                const newCount = currentCount + 1;
                updateDOM(newCount, true);

                makeFeedback(id, '1', '0').then(() => {
                    localStorage.setItem(`likes.${id}`, '1');
                    localStorage.setItem(`likes.${id}.count`, newCount);
                });

                hasLiked = true;
            } else {
                const newCount = Math.max(0, currentCount - 1);
                updateDOM(newCount, false);

                makeFeedback(id, '0', '0').then(() => {
                    localStorage.removeItem(`likes.${id}`);
                    localStorage.setItem(`likes.${id}.count`, newCount);
                });

                hasLiked = false;
            }
        });
    });
}

/**
 * Simulates feedback request.
 * @param {string} id - The ID of the item being liked.
 * @param {string} like - '1' to like, '0' to unlike.
 * @param {string} dislike - Always '0'.
 * @returns {Promise} Resolves when simulated request completes.
 */
function makeFeedback(id, like, dislike) {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve();
        }, 300);
    });
}

// Initialize feedback functionality when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    feedbackAction();
});
