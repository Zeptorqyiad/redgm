(function () {
    'use strict';

    function initSearchModal() {
        const mobileSearch = new SearchModal();
        mobileSearch.init();
    }

    document.addEventListener('DOMContentLoaded', function () {
        initSearchModal();
    });
})();