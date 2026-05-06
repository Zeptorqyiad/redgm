function getSelectedTabValue(tabsContainer) {
    const activeTabs = tabsContainer.querySelectorAll('.budget-tab.active');
    if (activeTabs.length === 0) {
        return 'Не выбрано';
    }
    return activeTabs[0].textContent.trim();
}

document.addEventListener('DOMContentLoaded', function() {
    const tabsContainers = document.querySelectorAll('.form__budget--tabs');
    if (!tabsContainers.length) return;

    tabsContainers.forEach(tabsContainer => {
        const form = tabsContainer.closest('form');
        const tabs = tabsContainer.querySelectorAll('.budget-tab');
        const descriptions = tabsContainer.querySelectorAll('.form__budget--desc');

        const checkTabSelection = () => {
            const activeTabs = tabsContainer.querySelectorAll('.budget-tab.active');
            const isTabSelected = activeTabs.length > 0;
            const shouldHighlight = !isTabSelected;

            descriptions.forEach(desc => {
                desc.style.color = shouldHighlight ? '#999691' : '#999691';
            });

            return isTabSelected;
        };

        tabs.forEach(tab => {
            tab.addEventListener('click', function() {
                tabsContainer.querySelectorAll('.budget-tab').forEach(t => t.classList.remove('active'));
                this.classList.add('active');
                checkTabSelection();
            });
        });

        if (form) {
            form.addEventListener('submit', function(e) {
                if (!checkTabSelection()) {
                    e.preventDefault();
                    const hiddenInput = document.createElement('input');
                    hiddenInput.type = 'hidden';
                    hiddenInput.name = 'activeTabs';
                    hiddenInput.value = 'Не выбрано';
                    form.appendChild(hiddenInput);
                }
            });
        }

        checkTabSelection();
    });
});