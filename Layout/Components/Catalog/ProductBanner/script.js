document.addEventListener('DOMContentLoaded', () => {
    const anchorLinks = document.querySelectorAll('.product-banner__buttons a[href^="#"]');
    anchorLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('href').substring(1);
            const targetElement = document.getElementById(targetId);
            if (targetElement) {
                let offset = window.innerWidth < 576 ? 200 : 100;
                const targetScroll = targetElement.getBoundingClientRect().top + window.scrollY - offset;
                window.scrollTo({
                    top: targetScroll,
                    behavior: 'smooth'
                });
            }
        });
    });

    const weightContainers = document.querySelectorAll('.product-banner__weight--btns');

    if (weightContainers.length > 0) {
        let firstWeightContainer = weightContainers[0];
        let firstWeightButtons = firstWeightContainer.querySelectorAll('.product-banner__weight--button');
        if (firstWeightButtons.length > 0 && document.querySelectorAll('.product-banner__weight--button.active').length === 0) {
            let selectedWeight = firstWeightButtons[0].textContent.trim().toLowerCase();
            weightContainers.forEach(container => {
                let containerButtons = container.querySelectorAll('.product-banner__weight--button');
                containerButtons.forEach(btn => {
                    if (btn.textContent.trim().toLowerCase() === selectedWeight) {
                        btn.classList.add('active');
                    }
                });
            });
        }
    }

    weightContainers.forEach(container => {
        let buttons = container.querySelectorAll('.product-banner__weight--button');
        buttons.forEach(button => {
            button.addEventListener('click', function() {
                let selectedWeight = this.textContent.trim().toLowerCase();
                weightContainers.forEach(c => {
                    let cButtons = c.querySelectorAll('.product-banner__weight--button');
                    cButtons.forEach(b => b.classList.remove('active'));
                });
                weightContainers.forEach(c => {
                    let cButtons = c.querySelectorAll('.product-banner__weight--button');
                    cButtons.forEach(b => {
                        if (b.textContent.trim().toLowerCase() === selectedWeight) {
                            b.classList.add('active');
                        }
                    });
                });
            });
        });
    });

    const packageContainers = document.querySelectorAll('.product-banner__package--btns');

    if (packageContainers.length > 0) {
        let firstPackageContainer = packageContainers[0];
        let firstPackageButtons = firstPackageContainer.querySelectorAll('.product-banner__packaging--button');
        if (firstPackageButtons.length > 0 && document.querySelectorAll('.product-banner__packaging--button.active').length === 0) {
            let selectedPackage = firstPackageButtons[0].textContent.trim().toLowerCase();
            packageContainers.forEach(container => {
                let containerButtons = container.querySelectorAll('.product-banner__packaging--button');
                containerButtons.forEach(btn => {
                    if (btn.textContent.trim().toLowerCase() === selectedPackage) {
                        btn.classList.add('active');
                    }
                });
            });
        }
    }

    packageContainers.forEach(container => {
        let buttons = container.querySelectorAll('.product-banner__packaging--button');
        buttons.forEach(button => {
            button.addEventListener('click', function() {
                let selectedPackage = this.textContent.trim().toLowerCase();
                packageContainers.forEach(c => {
                    let cButtons = c.querySelectorAll('.product-banner__packaging--button');
                    cButtons.forEach(b => b.classList.remove('active'));
                });
                packageContainers.forEach(c => {
                    let cButtons = c.querySelectorAll('.product-banner__packaging--button');
                    cButtons.forEach(b => {
                        if (b.textContent.trim().toLowerCase() === selectedPackage) {
                            b.classList.add('active');
                        }
                    });
                });
            });
        });
    });
});