(function() {
    'use strict';

    // Key map
    const ENTER = 13;
    const ESCAPE = 27;

    function toggleNavigation(toggle, menu) {
        const isExpanded = menu.getAttribute("aria-expanded") === "true";
        menu.setAttribute("aria-expanded", !isExpanded);
        toggle.setAttribute("aria-expanded", !isExpanded);
    }

    function closeNavigation(toggle, menu) {
        menu.setAttribute("aria-expanded", false);
        toggle.setAttribute("aria-expanded", false);
        toggle.focus();
    }

    // Navigation

    window.addEventListener("DOMContentLoaded", () => {
        const menuButton = document.querySelector(".header .menu-button-mobile");
        const menuList = document.querySelector("#user-nav-mobile");

        //    menuButton.addEventListener("click", (event) => {
        //    event.stopPropagation();
        //  toggleNavigation(menuButton, menuList);
        // });

        if (!menuList) {
            return;
        }

        menuList.addEventListener("keyup", (event) => {
            if (event.keyCode === ESCAPE) {
                event.stopPropagation();
                closeNavigation(menuButton, menuList);
            }
        });

        // Toggles expanded aria to collapsible elements
        const collapsible = document.querySelectorAll(
            ".collapsible-nav, .collapsible-sidebar"
        );

        collapsible.forEach((element) => {
            const toggle = element.querySelector(
                ".collapsible-nav-toggle, .collapsible-sidebar-toggle"
            );

            element.addEventListener("click", () => {
                toggleNavigation(toggle, element);
            });

            element.addEventListener("keyup", (event) => {
                console.log("escape");
                if (event.keyCode === ESCAPE) {
                    closeNavigation(toggle, element);
                }
            });
        });

        // If multibrand search has more than 5 help centers or categories collapse the list
        const multibrandFilterLists = document.querySelectorAll(
            ".multibrand-filter-list"
        );
        multibrandFilterLists.forEach((filter) => {
            if (filter.children.length > 6) {
                // Display the show more button
                const trigger = filter.querySelector(".see-all-filters");
                trigger.setAttribute("aria-hidden", false);

                // Add event handler for click
                trigger.addEventListener("click", (event) => {
                    event.stopPropagation();
                    trigger.parentNode.removeChild(trigger);
                    filter.classList.remove("multibrand-filter-list--collapsed");
                });
            }
        });
    });

    const isPrintableChar = (str) => {
        return str.length === 1 && str.match(/^\S$/);
    };

    function Dropdown(toggle, menu) {
        this.toggle = toggle;
        this.menu = menu;

        this.menuPlacement = {
            top: menu.classList.contains("dropdown-menu-top"),
            end: menu.classList.contains("dropdown-menu-end"),
        };

        this.toggle.addEventListener("click", this.clickHandler.bind(this));
        this.toggle.addEventListener("keydown", this.toggleKeyHandler.bind(this));
        this.menu.addEventListener("keydown", this.menuKeyHandler.bind(this));
        document.body.addEventListener("click", this.outsideClickHandler.bind(this));

        const toggleId = this.toggle.getAttribute("id") || crypto.randomUUID();
        const menuId = this.menu.getAttribute("id") || crypto.randomUUID();

        this.toggle.setAttribute("id", toggleId);
        this.menu.setAttribute("id", menuId);

        this.toggle.setAttribute("aria-controls", menuId);
        this.menu.setAttribute("aria-labelledby", toggleId);

        if (!this.toggle.hasAttribute("aria-haspopup")) {
            this.toggle.setAttribute("aria-haspopup", "true");
        }

        if (!this.menu.hasAttribute("aria-expanded")) {
            this.menu.setAttribute("aria-expanded", "false");
        }

        this.toggleIcon = this.toggle.querySelector(".dropdown-chevron-icon");
        if (this.toggleIcon) {
            this.toggleIcon.setAttribute("aria-hidden", "true");
        }

        this.menu.setAttribute("tabindex", -1);

        this.menuItems.forEach((menuItem) => {
            menuItem.tabIndex = -1;
        });

        this.focusedIndex = -1;
    }

    Dropdown.prototype = {

        get isExpanded() {
            return this.menu.getAttribute("aria-expanded") === "true";
        },

        get menuItems() {
            return Array.prototype.slice.call(
                this.menu.querySelectorAll("[role='menuitem']")
            );
        },

        dismiss: function() {
            if (!this.isExpanded) return;

            this.menu.setAttribute("aria-expanded", "false");
            this.menu.classList.remove("dropdown-menu-end", "dropdown-menu-top");
            this.focusedIndex = -1;
        },

        open: function() {
            if (this.isExpanded) return;

            this.menu.setAttribute("aria-expanded", "true");

            var menuRect = this.menu.getBoundingClientRect();
            var availableSpaceAbove = menuRect.top;
            var availableSpaceBelow = window.innerHeight - menuRect.bottom;

            if (availableSpaceAbove > availableSpaceBelow) {
                this.menu.classList.add("dropdown-menu-top");
            } else {
                this.menu.classList.remove("dropdown-menu-top");
            }
        },

        handleOverflow: function() {
            var rect = this.menu.getBoundingClientRect();

            var overflow = {
                right: rect.left < 0 || rect.left + rect.width > window.innerWidth,
                bottom: rect.top < 0 || rect.top + rect.height > window.innerHeight,
            };

            if (overflow.right || this.menuPlacement.end) {
                this.menu.classList.add("dropdown-menu-end");
            }

            if (overflow.bottom || this.menuPlacement.top) {
                this.menu.classList.add("dropdown-menu-top");
            }

            if (this.menu.getBoundingClientRect().top < 0) {
                this.menu.classList.remove("dropdown-menu-top");
            }
        },

        focusByIndex: function(index) {
            if (!this.menuItems.length) return;

            this.menuItems.forEach((item, itemIndex) => {
                if (itemIndex === index) {
                    item.tabIndex = 0;
                    item.focus();
                } else {
                    item.tabIndex = -1;
                }
            });

            this.focusedIndex = index;
        },

        focusFirstMenuItem: function() {
            if (!this.menuItems.length) return;
            this.focusByIndex(0);
        },

        focusLastMenuItem: function() {
            if (!this.menuItems.length) return;
            this.focusByIndex(this.menuItems.length - 1);
        },

        focusNextMenuItem: function(currentItem) {
            if (!this.menuItems.length) return;

            var currentIndex = this.menuItems.indexOf(currentItem);
            var nextIndex = currentIndex === this.menuItems.length - 1 || currentIndex < 0 ? 0 : currentIndex + 1;

            this.focusByIndex(nextIndex);
        },

        focusPreviousMenuItem: function(currentItem) {
            if (!this.menuItems.length) return;

            var currentIndex = this.menuItems.indexOf(currentItem);
            var previousIndex = currentIndex <= 0 ? this.menuItems.length - 1 : currentIndex - 1;

            this.focusByIndex(previousIndex);
        },

        focusByChar: function(currentItem, char) {
            char = char.toLowerCase();

            const itemChars = this.menuItems.map((menuItem) =>
                menuItem.textContent.trim()[0].toLowerCase()
            );

            const startIndex =
                (this.menuItems.indexOf(currentItem) + 1) % this.menuItems.length;

            let index = itemChars.indexOf(char, startIndex);

            if (index === -1) {
                index = itemChars.indexOf(char, 0);
            }

            if (index > -1) {
                this.focusByIndex(index);
            }
        },

        outsideClickHandler: function(e) {
            if (
                this.isExpanded &&
                !this.toggle.contains(e.target) &&
                !e.composedPath().includes(this.menu)
            ) {
                this.dismiss();
                this.toggle.focus();
            }
        },

        clickHandler: function() {
            if (this.isExpanded) {
                this.dismiss();
            } else {
                this.open();
            }
        },

        toggleKeyHandler: function(e) {
            const key = e.key;

            switch (key) {
                case "Enter":
                case " ":
                case "ArrowDown":
                case "Down": {
                    e.preventDefault();

                    this.open();
                    this.focusFirstMenuItem();
                    break;
                }
                case "ArrowUp":
                case "Up": {
                    e.preventDefault();

                    this.open();
                    this.focusLastMenuItem();
                    break;
                }
                case "Esc":
                case "Escape": {
                    e.preventDefault();

                    this.dismiss();
                    this.toggle.focus();
                    break;
                }
            }
        },

        menuKeyHandler: function(e) {
            const key = e.key;
            var firstItem = this.menuItems[0];
            var lastItem = this.menuItems[this.menuItems.length - 1];
            var currentElement = e.target;

            if (e.ctrlKey || e.altKey || e.metaKey) {
                return;
            }

            switch (key) {
                case "Esc":
                case "Escape": {
                    this.dismiss();
                    this.toggle.focus();
                    break;
                }
                case "ArrowDown":
                case "Down": {
                    e.preventDefault();
                    this.focusNextMenuItem(currentElement);
                    break;
                }
                case "ArrowUp":
                case "Up": {
                    e.preventDefault();
                    this.focusPreviousMenuItem(currentElement);
                    break;
                }
                case "Tab": {
                    if (e.shiftKey) {
                        if (currentElement === firstItem) {
                            this.dismiss();
                        } else {
                            e.preventDefault();
                            this.focusPreviousMenuItem(currentElement);
                        }
                    } else if (currentElement === lastItem) {
                        this.dismiss();
                    } else {
                        e.preventDefault();
                        this.focusNextMenuItem(currentElement);
                    }
                    break;
                }
                case "Enter":
                case " ": {
                    e.preventDefault();
                    currentElement.click();
                    break;
                }
                default: {
                    if (typeof isPrintableChar !== "undefined" && isPrintableChar(key)) {
                        e.stopPropagation();
                        e.preventDefault();
                        this.focusByChar(currentElement, key);
                    }
                }
            }
        },
    };


    // Drodowns

    window.addEventListener("DOMContentLoaded", () => {
        const dropdowns = [];
        const dropdownToggles = document.querySelectorAll(".dropdown-toggle");

        dropdownToggles.forEach((toggle) => {
            const menu = toggle.nextElementSibling;
            if (menu && menu.classList.contains("dropdown-menu")) {
                dropdowns.push(new Dropdown(toggle, menu));
            }
        });

        document.addEventListener("click", function(evt) {
            dropdowns.forEach(function(dropdown) {
                if (!dropdown.toggle.contains(evt.target)) {
                    dropdown.dismiss();
                }
            });
        });
    });

    // Social Share

    window.addEventListener("DOMContentLoaded", () => {
        const links = document.querySelectorAll(".share a");
        links.forEach((anchor) => {
            anchor.addEventListener("click", (event) => {
                event.preventDefault();
                window.open(anchor.href, "", "height = 500, width = 500");
            });
        });
    });

    // Vanilla JS debounce function, by Josh W. Comeau:
    // https://www.joshwcomeau.com/snippets/javascript/debounce/
    function debounce(callback, wait) {
        let timeoutId = null;
        return (...args) => {
            window.clearTimeout(timeoutId);
            timeoutId = window.setTimeout(() => {
                callback.apply(null, args);
            }, wait);
        };
    }

    // Define variables for search field
    let searchFormFilledClassName = "search-has-value";
    let searchFormSelector = "form[role='search']";

    // Clear the search input, and then return focus to it
    function clearSearchInput(event) {
        event.target
            .closest(searchFormSelector)
            .classList.remove(searchFormFilledClassName);

        let input;
        if (event.target.tagName === "INPUT") {
            input = event.target;
        } else if (event.target.tagName === "BUTTON") {
            input = event.target.previousElementSibling;
        } else {
            input = event.target.closest("button").previousElementSibling;
        }
        input.value = "";
        input.focus();
    }

    // Have the search input and clear button respond
    // when someone presses the escape key, per:
    // https://twitter.com/adambsilver/status/1152452833234554880
    function clearSearchInputOnKeypress(event) {
        const searchInputDeleteKeys = ["Delete", "Escape"];
        if (searchInputDeleteKeys.includes(event.key)) {
            clearSearchInput(event);
        }
    }

    // Create an HTML button that all users -- especially keyboard users --
    // can interact with, to clear the search input.
    // To learn more about this, see:
    // https://adrianroselli.com/2019/07/ignore-typesearch.html#Delete
    // https://www.scottohara.me/blog/2022/02/19/custom-clear-buttons.html
    function buildClearSearchButton(inputId) {
        const button = document.createElement("button");
        button.setAttribute("type", "button");
        button.setAttribute("aria-controls", inputId);
        button.classList.add("clear-button");
        const buttonLabel = window.searchClearButtonLabelLocalized;
        const icon = `<svg xmlns='http://www.w3.org/2000/svg' width='12' height='12' focusable='false' role='img' viewBox='0 0 12 12' aria-label='${buttonLabel}'><path stroke='currentColor' stroke-linecap='round' stroke-width='2' d='M3 9l6-6m0 6L3 3'/></svg>`;
        button.innerHTML = icon;
        button.addEventListener("click", clearSearchInput);
        button.addEventListener("keyup", clearSearchInputOnKeypress);
        return button;
    }

    // Append the clear button to the search form
    function appendClearSearchButton(input, form) {
        const searchClearButton = buildClearSearchButton(input.id);
        form.append(searchClearButton);
        if (input.value.length > 0) {
            form.classList.add(searchFormFilledClassName);
        }
    }

    // Add a class to the search form when the input has a value;
    // Remove that class from the search form when the input doesn't have a value.
    // Do this on a delay, rather than on every keystroke.
    const toggleClearSearchButtonAvailability = debounce((event) => {
        const form = event.target.closest(searchFormSelector);
        form.classList.toggle(
            searchFormFilledClassName,
            event.target.value.length > 0
        );
    }, 200);

    // Search

    window.addEventListener("DOMContentLoaded", () => {
        // Set up clear functionality for the search field
        const searchForms = [...document.querySelectorAll(searchFormSelector)];
        const searchInputs = searchForms.map((form) =>
            form.querySelector("input[type='search']")
        );
        searchInputs.forEach((input) => {
            appendClearSearchButton(input, input.closest(searchFormSelector));
            input.addEventListener("keyup", clearSearchInputOnKeypress);
            input.addEventListener("keyup", toggleClearSearchButtonAvailability);
        });
    });


    // In some cases we should preserve focus after page reload
    const key = "returnFocusTo";

    function saveFocus() {
        const activeElementId = document.activeElement.getAttribute("id");
        sessionStorage.setItem(key, "#" + activeElementId);
    }

    function returnFocus() {
        const returnFocusTo = sessionStorage.getItem(key);
        if (returnFocusTo) {
            sessionStorage.removeItem("returnFocusTo");
            const returnFocusToEl = document.querySelector(returnFocusTo);
            returnFocusToEl && returnFocusToEl.focus && returnFocusToEl.focus();
        }
    }

    // Forms

    window.addEventListener("DOMContentLoaded", () => {
        // In some cases we should preserve focus after page reload
        returnFocus();

        // show form controls when the textarea receives focus or back button is used and value exists
        const commentContainerTextarea = document.querySelector(
            ".comment-container textarea"
        );
        const commentContainerFormControls = document.querySelector(
            ".comment-form-controls, .comment-ccs"
        );

        if (commentContainerTextarea) {
            commentContainerTextarea.addEventListener(
                "focus",
                function focusCommentContainerTextarea() {
                    commentContainerFormControls.style.display = "block";
                    commentContainerTextarea.removeEventListener(
                        "focus",
                        focusCommentContainerTextarea
                    );
                }
            );

            if (commentContainerTextarea.value !== "") {
                commentContainerFormControls.style.display = "block";
            }
        }

        // Expand Request comment form when Add to conversation is clicked
        const showRequestCommentContainerTrigger = document.querySelector(
            ".request-container .comment-container .comment-show-container"
        );
        const requestCommentFields = document.querySelectorAll(
            ".request-container .comment-container .comment-fields"
        );
        const requestCommentSubmit = document.querySelector(
            ".request-container .comment-container .request-submit-comment"
        );

        if (showRequestCommentContainerTrigger) {
            showRequestCommentContainerTrigger.addEventListener("click", () => {
                showRequestCommentContainerTrigger.style.display = "none";
                Array.prototype.forEach.call(requestCommentFields, (element) => {
                    element.style.display = "block";
                });
                requestCommentSubmit.style.display = "inline-block";

                if (commentContainerTextarea) {
                    commentContainerTextarea.focus();
                }
            });
        }

        // Mark as solved button
        const requestMarkAsSolvedButton = document.querySelector(
            ".request-container .mark-as-solved:not([data-disabled])"
        );
        const requestMarkAsSolvedCheckbox = document.querySelector(
            ".request-container .comment-container input[type=checkbox]"
        );
        const requestCommentSubmitButton = document.querySelector(
            ".request-container .comment-container input[type=submit]"
        );

        if (requestMarkAsSolvedButton) {
            requestMarkAsSolvedButton.addEventListener("click", () => {
                requestMarkAsSolvedCheckbox.setAttribute("checked", true);
                requestCommentSubmitButton.disabled = true;
                requestMarkAsSolvedButton.setAttribute("data-disabled", true);
                requestMarkAsSolvedButton.form.submit();
            });
        }

        // Change Mark as solved text according to whether comment is filled
        const requestCommentTextarea = document.querySelector(
            ".request-container .comment-container textarea"
        );

        const usesWysiwyg =
            requestCommentTextarea &&
            requestCommentTextarea.dataset.helper === "wysiwyg";

        function isEmptyPlaintext(s) {
            return s.trim() === "";
        }

        function isEmptyHtml(xml) {
            const doc = new DOMParser().parseFromString(`<_>${xml}</_>`, "text/xml");
            const img = doc.querySelector("img");
            return img === null && isEmptyPlaintext(doc.children[0].textContent);
        }

        const isEmpty = usesWysiwyg ? isEmptyHtml : isEmptyPlaintext;

        if (requestCommentTextarea) {
            requestCommentTextarea.addEventListener("input", () => {
                if (isEmpty(requestCommentTextarea.value)) {
                    if (requestMarkAsSolvedButton) {
                        requestMarkAsSolvedButton.innerText =
                            requestMarkAsSolvedButton.getAttribute("data-solve-translation");
                    }
                } else {
                    if (requestMarkAsSolvedButton) {
                        requestMarkAsSolvedButton.innerText =
                            requestMarkAsSolvedButton.getAttribute(
                                "data-solve-and-submit-translation"
                            );
                    }
                }
            });
        }

        const selects = document.querySelectorAll(
            "#request-status-select, #request-organization-select"
        );

        selects.forEach((element) => {
            element.addEventListener("change", (event) => {
                event.stopPropagation();
                saveFocus();
                element.form.submit();
            });
        });

        // Submit requests filter form on search in the request list page
        const quickSearch = document.querySelector("#quick-search");
        if (quickSearch) {
            quickSearch.addEventListener("keyup", (event) => {
                if (event.keyCode === ENTER) {
                    event.stopPropagation();
                    saveFocus();
                    quickSearch.form.submit();
                }
            });
        }

        // Submit organization form in the request page
        const requestOrganisationSelect = document.querySelector(
            "#request-organization select"
        );

        if (requestOrganisationSelect) {
            requestOrganisationSelect.addEventListener("change", () => {
                requestOrganisationSelect.form.submit();
            });

            requestOrganisationSelect.addEventListener("click", (e) => {
                // Prevents Ticket details collapsible-sidebar to close on mobile
                e.stopPropagation();
            });
        }

        // If there are any error notifications below an input field, focus that field
        const notificationElm = document.querySelector(".notification-error");
        if (
            notificationElm &&
            notificationElm.previousElementSibling &&
            typeof notificationElm.previousElementSibling.focus === "function"
        ) {
            notificationElm.previousElementSibling.focus();
        }
    });

    // Toggles expanded aria to collapsible elements
    var collapsibleSidebar = document.querySelectorAll('.collapsible-sidebar');

    Array.prototype.forEach.call(collapsibleSidebar, function(el) {
        var toggleButton = el.querySelector('.collapsible-sidebar-toggle');

        // Fix: Inject the missing attribute immediately on layout render
        if (el && !el.hasAttribute('aria-expanded')) {
            el.setAttribute('aria-expanded', 'false');
        }

        if (el) {
            el.addEventListener('click', function(e) {
                // 1. If clicking a link or the list inside the menu, let it route normally
                if (e.target.closest('a') || e.target.closest('ul')) {
                    return;
                }

                // 2. Otherwise, treat the whole div/label as the toggle trigger
                e.stopPropagation();
                var isExpanded = el.getAttribute('aria-expanded') === 'true';
                el.setAttribute('aria-expanded', !isExpanded);
                if (toggleButton) {
                    toggleButton.setAttribute('aria-expanded', !isExpanded);
                }
            });
        }
    });

})();



/******************************** Engineering Codes Starts Below ***************************************************************************************/

// New Java Script code in 2022
(function scrollTopSetup() {
    // Up Arrow
    // browser window scroll (in pixels) after which the "back to top" link is shown
    var offset = 300,

        // browser window scroll (in pixels) after which the "back to top" link opacity is reduced
        offset_opacity = 1200,

        //duration of the top scrolling animation (in ms)
        scroll_top_duration = 700,

        //grab the "back to top" link
        $back_to_top = document.querySelector('.cd-top');

    // hide or show the "back to top" link
    window.addEventListener('scroll', function(e) {
        (window.scrollY > offset) ? $back_to_top.classList.add('cd-is-visible', 'cd-fade-out'): $back_to_top.classList.remove('cd-is-visible', 'cd-fade-out');
    });

    //smooth scroll to top
    $back_to_top.addEventListener('click', function(e) {
        e.preventDefault();
        scroll({
            top: 0,
            behavior: "smooth"
        });
    });

})();


// Dictionary
//Replace the asset 'dictionary.js' or re-upload it with the same name

// Maps page locale to translated RobloxDictionary
(async function() {

    function getTooltipId(el) {
        const classes = el.classList;
        for (let i = 0; i < classes.length; i++) {
            if (classes[i] !== 'tooltip') return classes[i];
        }
        return '';
    }

    function getCurrentLocale() {
        let autolocale = location.pathname.match(/^\/hc\/([^\/]+)\/articles\//);
        if (!autolocale || !autolocale[1]) return 'en-us';
        return autolocale[1];
    }

    async function fetchDictionaryHTML(url) {
        try {
            const response = await fetch(url);
            if (!response.ok) return null;
            const html = await response.text();
            const parser = new DOMParser();
            return parser.parseFromString(html, 'text/html');
        } catch (e) {
            console.error('Failed to fetch dictionary article:', e);
            return null;
        }
    }

    function processkeys(word) {
        const clean = word.trim();
        let key = clean.toLowerCase().replace(/\s+/g, '_');
        const replacements = {
            "community": "roblox-community"
        };
        if (replacements[key]) {
            key = replacements[key];
        }
        return key;
    }

    // Explicitly bind to elements AFTER they are successfully populated in the DOM
    function bindTooltipEvents() {
        const tooltips = document.querySelectorAll('.tooltip');

        tooltips.forEach(tooltip => {
            const tooltipText = tooltip.querySelector('.tooltiptext');
            if (!tooltipText) return;

            tooltipText.style.pointerEvents = 'none';

            tooltip.addEventListener('mouseenter', () => {
                tooltipText.style.display = 'block';
                tooltipText.offsetHeight; // force reflow
                adjustTooltipPosition(tooltip, tooltipText);
                tooltipText.style.opacity = '1';
            });

            tooltip.addEventListener('mouseleave', () => {
                tooltipText.style.opacity = '0';
                tooltipText.style.display = 'none';

                tooltipText.style.left = '50%';
                tooltipText.style.transform = 'translateX(-50%)';
                tooltipText.style.right = 'auto';
            });
        });
    }

    async function initTooltips() {
        const locale = getCurrentLocale();
        const enURL = "/hc/en-us/articles/4415545981332";
        const localeURL = "/hc/" + locale + "/articles/4415545981332";

        const enDoc = await fetchDictionaryHTML(enURL);
        if (!enDoc) return;

        const dictionary = {};

        if (locale === "en-us") {
            const enRows = enDoc.querySelectorAll("table tr");
            enRows.forEach(row => {
                const cells = row.querySelectorAll("td");
                if (!cells[0] || !cells[1]) return;
                const key = processkeys(cells[0].textContent);
                const val = cells[1].innerHTML.trim();
                if (key && val) dictionary[key] = val;
            });
        } else {
            const localeDoc = await fetchDictionaryHTML(localeURL);
            if (!localeDoc) return;

            const enRows = enDoc.querySelectorAll("table tr");
            const locRows = localeDoc.querySelectorAll("table tr");

            locRows.forEach((locRow, i) => {
                const locCells = locRow.querySelectorAll("td");
                const enRow = enRows[i];
                if (!enRow) return;

                const enCells = enRow.querySelectorAll("td");
                if (!enCells[0] || !locCells || !locCells[1]) return;

                const key = processkeys(enCells[0].textContent);
                const val = locCells[1].innerHTML.trim();
                if (key && val) dictionary[key] = val;
            });
        }

        const tooltipElements = document.querySelectorAll('.tooltip');
        tooltipElements.forEach(el => {
            const tooltipId = getTooltipId(el);
            var key = tooltipId.toLowerCase().trim();
            var meaning = dictionary[key];

            if (meaning) {
                var span = document.createElement('span');
                span.className = "tooltiptext";
                span.innerHTML = meaning;
                span.querySelectorAll('*').forEach(n => {
                    n.style.margin = '0';
                });
                el.appendChild(span);
            }
        });

        bindTooltipEvents();
    }

    initTooltips();
})();
//////////////////////Dictionary End/////////////////////////////

// Adjusts the horizontal position of a tooltip text element to ensure it stays within the viewport.
// It checks for overflow on both the left and right sides and adjusts accordingly.
function adjustTooltipPosition(triggerElement, tooltipTextElement) {
    const tooltipRect = tooltipTextElement.getBoundingClientRect();
    const viewportWidth = window.innerWidth || document.documentElement.clientWidth;

    if (tooltipRect.left < 0) {
        tooltipTextElement.style.left = '0';
        tooltipTextElement.style.transform = 'translateX(0)';
        tooltipTextElement.style.right = 'auto';
    } else if (tooltipRect.right > viewportWidth) {
        tooltipTextElement.style.left = 'auto';
        tooltipTextElement.style.transform = 'translateX(0)';
        tooltipTextElement.style.right = '0';
    } else {
        tooltipTextElement.style.left = '50%';
        tooltipTextElement.style.transform = 'translateX(-50%)';
        tooltipTextElement.style.right = 'auto';
    }
}


document.addEventListener('DOMContentLoaded', () => {
    const tooltips = document.querySelectorAll('.tooltip');
    tooltips.forEach(tooltip => {
        const tooltipText = tooltip.querySelector('.tooltiptext');
        tooltip.addEventListener('mouseenter', () => {
            tooltipText.style.display = 'block';
            tooltipText.offsetHeight; // forces the browser to apply layout changes, here the element is still hidden
            // between those two lines, we should see a small scrollbar due to the layout shift but hard to avoid :(
            adjustTooltipPosition(tooltip, tooltipText);

            tooltipText.style.opacity = '1';
        });

        tooltip.addEventListener('mouseleave', () => {
            tooltipText.style.opacity = '0';
            tooltipText.style.display = 'none';
            // general cleanup
            tooltipText.style.left = '50%';
            tooltipText.style.transform = 'translateX(-50%)';
            tooltipText.style.right = 'auto';
        });
    });
});

// Custom Sidebar Implementation
const customSidebarTocEl = document.getElementsByClassName('custom-sidebar-toc')[0];

// Check if there's a custom sidebar table of contents on the page
if (customSidebarTocEl) {
    // links navigate 100px above the actual section, so that the content is centered
    window.addEventListener("hashchange", function() {
        window.scroll({
            left: window.scrollX,
            top: window.scrollY - 100,
        });
    });

    // first, grab all the main sections
    const sectionEls = document.getElementsByClassName('article-section');

    // iterate through each section on page creating a new array of objects
    // holding the section id and title and subsections
    const sections = Array.from(sectionEls).map((sectionEl) => {
        const sectionId = sectionEl.getAttribute('id');
        const sectionTitle = sectionEl.getElementsByTagName('summary')[0].innerHTML;

        const subsectionEls = sectionEl.getElementsByClassName('article-subsection');
        const subsections = Array.from(subsectionEls).map((subsectionEl) => {
            const subsectionId = subsectionEl.getAttribute('id');
            const subsectionTitle = subsectionEl.getElementsByTagName('summary')[0].innerHTML;

            const tertiarySectionEls = subsectionEl.getElementsByClassName('article-tertiary-section');
            const tertiarySections = Array.from(tertiarySectionEls).map((tertiarySectionEl) => {
                const tertiarySectionId = tertiarySectionEl.getAttribute('id');
                const tertiarySectionTitle = tertiarySectionEl.getElementsByTagName('summary')[0].innerHTML;

                return {
                    tertiarySectionId,
                    tertiarySectionTitle,
                };
            });

            return {
                subsectionId,
                subsectionTitle,
                tertiarySections,
            };
        });

        return {
            sectionId,
            sectionTitle,
            subsections,
        };
    });

    // START: Create Table of Contents Elements
    const tocUl = document.createElement('ul');
    for (const section of sections) {
        const sectionLi = document.createElement('li');
        sectionLi.classList.add('section-title');
        tocUl.appendChild(sectionLi);

        const sectionLink = document.createElement('a');
        sectionLink.href = `#${section.sectionId}`;
        sectionLink.innerHTML = section.sectionTitle;
        sectionLi.appendChild(sectionLink);

        if (section.subsections.length < 1) {
            continue;
        }

        const subsectionUl = document.createElement('ul');
        sectionLi.appendChild(subsectionUl);

        for (const subsection of section.subsections) {
            const subsectionLi = document.createElement('li');
            subsectionLi.classList.add('blurb-title');
            subsectionUl.appendChild(subsectionLi);

            const subsectionLink = document.createElement('a');
            subsectionLink.href = `#${subsection.subsectionId}`;
            subsectionLink.innerHTML = subsection.subsectionTitle;
            subsectionLi.appendChild(subsectionLink);

            if (subsection.tertiarySections.length < 1) {
                console.log(`Subsection ${subsection.subsectionTitle} (id: ${subsection.subsectionId}) has no subsections :(`);
                continue;
            }

            const tertiarySectionUl = document.createElement('ul');
            subsectionLi.appendChild(tertiarySectionUl);

            for (const tertiarySection of subsection.tertiarySections) {
                const tertiarySectionLi = document.createElement('li');
                tertiarySectionLi.classList.add('sub-blurb-title');
                tertiarySectionUl.appendChild(tertiarySectionLi);

                const tertiarySectionLink = document.createElement('a');
                tertiarySectionLink.href = `#${tertiarySection.tertiarySectionId}`;
                tertiarySectionLink.innerHTML = tertiarySection.tertiarySectionTitle;
                tertiarySectionLi.appendChild(tertiarySectionLink);
            }
        }
    }
    // END: Create Table of Contents Elements

    // add the list to our custom sidebar element
    customSidebarTocEl.appendChild(tocUl);
}

// END OF  Custom Sidebar Implementation//

//Needed to import jQuery code in document_head.hbs 
$(window).scroll(function() {
    var scrollTop = $(document).scrollTop();
    var anchors = $('body').find('.article-section');

    for (var i = 0; i < anchors.length; i++) {
        if (scrollTop > $(anchors[i]).offset().top - 200 && scrollTop < $(anchors[i]).offset().top + $(anchors[i]).height() - 200) {
            $('.custom-sidebar-toc ul li a[href="#' + $(anchors[i]).attr('id') + '"]').addClass('active');
        } else {
            $('.custom-sidebar-toc ul li a[href="#' + $(anchors[i]).attr('id') + '"]').removeClass('active');
        }
    }
});

// ACCORDION EXPAND/COLLAPSE ALL BUTTON

// Reference the toggle link
var xa = document.getElementById('expAll');
// Register link on click event
if (xa) {
    xa.addEventListener('click', function(e) {
        //console.log('hi');
        var details = document.querySelectorAll('details');
        console.log(details);
        Array.from(details).forEach(function(obj, idx) {
            if (e.target.classList.contains('exp')) {
                obj.open = true;
                e.target.text = "Collapse All -";
            } else {
                obj.open = false;
                e.target.text = "Expand All +";
            }
        });

        e.target.classList.toggle('exp');
        e.target.classList.toggle('col');
    }, false);
}



// Redirect of untranslated articles

var notDefaultLanguage = window.location.href.indexOf('/en-us/') == -1;
var isArticle = window.location.href.indexOf('/articles/') > -1;
var isErrorPage = $(".error-page").length > 0;
// console.log('global log');

if (isArticle && notDefaultLanguage && isErrorPage) {
    var isNonEnglishFullLocale = window.location.href.match(/(.*\/hc\/)(?!en[\w-]*)([\w]+)[-][\w]+(\/.*)/);
    var newURL;
    if (isNonEnglishFullLocale) {
        // remove locale suffix
        newURL = window.location.href.replace(/(.*\/hc\/)([\w]+)[-][\w]+(\/.*)/, "$1$2$3");
    } else {
        // default to English (US)
        newURL = window.location.href.replace(/(.*\/hc\/)([\w-]+)(\/.*)/, "$1en-us$3");
    }
    window.location.href = newURL;
}

// remove specific locale variants that are only enabled for redirect purposes

// Hide particular language in language selector
var hideLanguageLinkByLocale = function(elements, localeId) {
    if (elements.length) {
        elements.each(function() {
            var link = $(this);
            var href = link.prop("href");
            if (new RegExp("/hc/change_language/" + localeId).test(href)) {
                link.hide();
            }
        });
    }
}

const robloxLocalesToExcludeFromDropdown = [
    "my_mm", "bs_ba", "kk_kz", "sk_sk", "da_dk", "ms_my", "sr_rs", "bn_bd",
    "si_lk", "fi_fi", "tr_tr", "ru_ru",
    "ko_kr", "uk_ua", "sq_al", "pl_pl", "ja_jp", "sl_sl", "km_kh",
    "it_it", "fr_fr", "hi_in", "fil_ph",
    "el_gr", "th_th", "ar_001", "nb_no", "vi_vn", "de_de", "id_id",
    "nl_nl", "cs_cz", "ka_ge", "bn-in", "ta-in", "sv-se",
    "ar-001", "cs-cz", "da-dk", "de-de", "el-gr",
    "fi-fi", "fil-ph", "fr-fr", "id-id", "it-it", "ja-jp",
    "ko-kr", "ms-my", "nb-no", "nl-nl", "pl-pl", "tr-tr",
    "uk-ua", "vi-vn", "pt-pt", "sk-sk"
];
robloxLocalesToExcludeFromDropdown.forEach(locale => {
    const localeWithDash = locale.replace('_', '-'); // Replace underscore with dash
    hideLanguageLinkByLocale($(".dropdown.language-selector a"), localeWithDash);
});

// End of Redirect of untranslated articles

/////Start of open in new window//////

function forceExternalLinksToNewTab() {
    var currentDomain = window.location.hostname;

    document.addEventListener('click', function(event) {
        var targetElement = event.target;

        while (targetElement && targetElement.tagName !== 'A') {
            targetElement = targetElement.parentNode;
        }

        if (!targetElement || targetElement.tagName !== 'A') {
            return;
        }

        var href = targetElement.getAttribute('href');

        if (!href || href.startsWith('#')) {
            return;
        }

        // Use a temporary link element to reliably parse the URL's hostname
        var tempLink = document.createElement('a');
        tempLink.href = href;
        var linkHostname = tempLink.hostname;

        if (href.startsWith('mailto:') || href.startsWith('tel:')) {
            return;
        }

        var isExternal = linkHostname && linkHostname !== currentDomain && !linkHostname.includes(".roblox.com");
        if (isExternal) {
            targetElement.setAttribute('target', '_blank');
        }
    });
}

forceExternalLinksToNewTab();

/////End of open in new window//////


/*====================================================================================================
= EVIDON: CONFIG =
====================================================================================================*/
const TESTING_ENABLED = window.location.hostname.includes("roblox15313");

window.dataLayer = window.dataLayer || [];

function gtag() {
    dataLayer.push(arguments);
}

gtag('consent', 'default', {
    'analytics_storage': 'denied',
    'ad_storage': 'denied',
    'ad_user_data': 'denied',
    'ad_personalization': 'denied',
    'wait_for_update': 2500
});

gtag('config', "G-9HRYHVCY79", {
    'cookie_domain': 'auto'
});

function watchForEvidonCookie(onSuccess, onFail) {
    const startTime = Date.now();
    const maxDuration = 2000;

    const checkInterval = setInterval(() => {
        const name = "_evidon_consent_cookie=";
        const decodedCookie = decodeURIComponent(document.cookie);
        const cookieArray = decodedCookie.split(';');
        let isConsentTypeOne = false;

        for (let i = 0; i < cookieArray.length; i++) {
            let c = cookieArray[i].trim();
            if (c.indexOf(name) === 0) {
                try {
                    const data = JSON.parse(c.substring(name.length));
                    if (data.consent_type === 1) {
                        isConsentTypeOne = true;
                        break;
                    }
                } catch (e) {}
            }
        }

        if (isConsentTypeOne) {
            clearInterval(checkInterval);
            onSuccess();
            return;
        }

        if (Date.now() - startTime >= maxDuration) {
            clearInterval(checkInterval);
            if (typeof onFail === 'function') {
                onFail();
            }
        }
    }, 200);
}

// PRIVACY-5235: Universal Analytics loader removed.


(function(id) {
    function append(scriptid, url, async) {
        var d = document,
            sn = 'script',
            f = d.getElementsByTagName(sn)[0];
        if (!f) f = d.head;
        var s = d.createElement(sn);
        s.async = async;
        s.id = scriptid;
        s.src = url;
        s.charset = 'utf-8';
        f.parentNode.insertBefore(s, f);
    }

    function is2parttld(value) {
        var tldindicators = ['co', 'com', 'info', 'web', 'info', 'gov', 'edu', 'biz', 'net', 'org'];
        var countryindicators = ['uk', 'us', 'fr', 'es', 'de', 'at', 'au', 'ae', 'be', 'br', 'ca', 'ch', 'cn', 'co', 'cz', 'dk', 'eg', 'eu', 'fi', 'gb', 'gr', 'hk', 'hr', 'hu', 'ie', 'in', 'jp', 'mx', 'nl', 'no', 'nz', 'pl', 'ro', 'ru', 'se'];
        return (tldindicators.indexOf(value) !== -1 || countryindicators.indexOf(value) !== -1);
    }

    function getRootDomain() {
        var parts = window.location.hostname.split('.');
        if (parts.length === 2) rootDomain = parts[0];
        else if (parts.length > 2) {
            // see if the next to last value is a common tld
            var part = parts[parts.length - 2];
            if (is2parttld(part)) {
                rootDomain = parts[parts.length - 3]; // go back one more
            } else {
                rootDomain = part;
            }
        }

        return TESTING_ENABLED ? "roblox" : rootDomain;
    }

    function hasUserConsented() {
        const name = "_evidon_consent_cookie=";
        const decodedCookie = decodeURIComponent(document.cookie);
        const cookieArray = decodedCookie.split(';');

        for (let i = 0; i < cookieArray.length; i++) {
            let c = cookieArray[i].trim();

            if (c.indexOf(name) === 0) {
                const jsonString = c.substring(name.length, c.length);

                try {
                    const data = JSON.parse(jsonString);
                    return data.consent_type === 1;
                } catch (e) {
                    return false;
                }
            }
        }

        return false;
    }

    // Force a cookie to expire if it exists
    function setCookieToExpire(name) {
        if ($.cookie && $.cookie(name)) {
            console.log("Expiring " + name)
            document.cookie = name + '=; Path=/; Domain=' + window.location.hostname + '; Expires=Thu, 01 Jan 1900 00:00:01 GMT;';
            document.cookie = name + '=; Path=/; Domain=.roblox.com; Expires=Thu, 01 Jan 1900 00:00:01 GMT;';
        }
    }

    // Handle google analytics cookies
    // PRIVACY-5235: analytics removed. Retained to expire cookies from prior sessions.
    handleGoogleAnalytics = function() {
        setCookieToExpire('_ga');
        setCookieToExpire('_gat');
        setCookieToExpire('_gid');
    }

    // PRIVACY-5235: under-13 session must never be offered a consent choice.
    if (document.cookie.split('; ').includes('RBXcp=restricted')) {
        handleGoogleAnalytics(true);
        var s = document.createElement('style');
        s.textContent = '#privacy-control-outer-link{display:none!important}';
        document.head.appendChild(s);
        return;
    }


    window.evidon = {};
    window.evidon.id = id;
    window.evidon.test = false; // set to true for non-production testing.
    //window.evidon.userid = '';

    var cdn = '//c.evidon.com/',
        rootDomain = getRootDomain(),
        noticecdn = cdn + 'sitenotice/';
    append('evidon-notice', noticecdn + 'evidon-sitenotice-tag.js', false);
    if (TESTING_ENABLED) {
        append('evidon-location', cdn + 'tag-fr/country.js', true);
    } else {
        append('evidon-location', cdn + 'geo/country.js', true);
    }
    append('evidon-themes', noticecdn + id + '/snthemes.js', true);
    if (rootDomain) append('evidon-settings', noticecdn + id + '/' + rootDomain + (window.evidon.test ? '/test' : '') + '/settings.js', true);

    window.evidon.priorConsentCallback = function(categories, vendors, cookies) {
        // add the tags which need to wait for prior consent
        // here.  This should be all your advertising tags and
        // probably most of your social and tracking tags.
        var handlers = {
            categories: {},
            vendors: {
                'google-analytics': 'handleGoogleAnalytics',
            }
        };

        for (var category in categories) {
            if (!categories[category]) continue;
            var handler = window.evidon[handlers.categories[category]];
            if (typeof handler === 'function') handler();
        }
        for (var vendor in vendors) {
            if (!vendors[vendor]) continue;
            var handler = window.evidon[handlers.vendors[vendor]];
            if (typeof handler === 'function') handler();
        }

        // Google analytics
        const hasVendorConsent = vendors['google-analytics'] === true || vendors.all === true;

        if (!hasVendorConsent) {
            handleGoogleAnalytics(true); // Opt out
        } else {
            watchForEvidonCookie(
                () => handleGoogleAnalytics(false), // Opt in
                () => handleGoogleAnalytics(true) // Opt out
            );
        }
    }

    window.evidon.closeCallback = function() {
        // this is executed if the user closed a UI element without either Accepting (providing consent)
        // or Declining (declining to provide consent).
    }

    window.evidon.consentWithdrawnCallback = function() {
        // this is exeucted if the user withdraws consent and elects to
        // no longer allow technologies to run on the site.
        handleGoogleAnalytics(true);
        window.evidon.notice.dropSuppressionCookie(360);
    }

    window.evidon.consentDeclinedCallback = function() {
        // this is executed if the user explicitly declines giving consent by
        // using a Decline button
        handleGoogleAnalytics(true);
        window.evidon.notice.dropSuppressionCookie(360);
    }
})(3822);

if (TESTING_ENABLED) {
    setTimeout(function() {
        // PRIVACY-5235: evidon is undefined when the under-13 guard suppresses it.
        if (window.evidon && window.evidon.notice) {
            window.evidon.notice.setDomain('en.help.roblox.com');
        }
    }, 2000);
}

// Listener for the evidon modal
const TARGET_ID = 'prc-tp-cat-message';
const INSERTION_HEADER_TEXT = 'Request Your Data';
const INJECTED_SIGNAL_ID = 'injected-gpc-signal'
const GPC_NO_SIGNAL_ID = 'privacy-control-no-signal-detected'
const GPC_DETECTED_HONORED_ID = 'privacy-control-detected-honored'
const GPC_DETECTED_UPDATED_ID = 'privacy-control-detected-updated'
const OUTER_EVIDON_LINK_ID = 'privacy-control-outer-link'

function findExistingConsent() {
    try {
        const localStorageKeys = Object.keys(localStorage);
        const prefix = "_evidon_consent_ls";

        const targetKey = localStorageKeys.find(key => key.startsWith(prefix));

        if (!targetKey) {
            return false;
        }

        const rawValue = localStorage.getItem(targetKey);
        const token = JSON.parse(rawValue);
        const categories = token.categories[1];

        if (!categories || typeof categories !== 'object') {
            return false;
        }
        for (const category in categories) {
            if (categories.hasOwnProperty(category) && categories[category] === true) {
                return true;
            }
        }
        return false;
    } catch (e) {
        return false;
    }
}

function injectCustomHtml(targetElement) {
    if (targetElement.querySelector('#' + INJECTED_SIGNAL_ID)) {
        return;
    }

    const insertionMarker = Array.from(targetElement.querySelectorAll('h2')).find(h2 =>
        h2.textContent.trim() === INSERTION_HEADER_TEXT
    );

    if (!insertionMarker) {
        return;
    }

    const no_signal_element = document.getElementById(GPC_NO_SIGNAL_ID);
    const detected_honored_element = document.getElementById(GPC_DETECTED_HONORED_ID);
    const detected_updated_element = document.getElementById(GPC_DETECTED_UPDATED_ID);

    var existing_consent = findExistingConsent();

    var customElementInnerText;

    var customElement = document.createElement('div');

    if ((navigator.globalPrivacyControl == true) || window.evidon && window.evidon.notice && window.evidon.notice.userGpcEnabled == true) {
        if (existing_consent) {
            customElementInnerText = detected_updated_element.innerHTML;
        } else {
            customElementInnerText = detected_honored_element.innerHTML;
        }
    } else {
        customElementInnerText = no_signal_element.innerHTML;
    }

    customElement.innerHTML = customElementInnerText + "<br>";

    customElement.id = INJECTED_SIGNAL_ID
    targetElement.insertBefore(customElement, insertionMarker);
}

// Check for element in the dom every 100ms for a max of 2s
function findEvidonModal() {
    const startTime = Date.now();
    const totalDuration = 2000;
    const checkInterval = 100;

    const intervalId = setInterval(() => {
        const targetElement = document.getElementById(TARGET_ID);
        const elapsedTime = Date.now() - startTime;

        if (targetElement) {
            clearInterval(intervalId);
            injectCustomHtml(targetElement);
            return;
        }


        if (elapsedTime >= totalDuration) {
            clearInterval(intervalId);
        }

    }, checkInterval);
}

const evidonLink = document.getElementById(OUTER_EVIDON_LINK_ID);
evidonLink.addEventListener('click', findEvidonModal, true);

// Try to find the banner that pops up and add a listener to it
// Search for the banner for a max of 5 seconds
const GPC_BANNER_ID = '_evidon_banner';
const existingBanner = document.getElementById(GPC_BANNER_ID);

function onBannerClick() {
    findEvidonModal();
}

if (existingBanner) {
    existingBanner.addEventListener('click', onBannerClick, true);
} else {
    const startTime = Date.now();
    const totalDuration = 5000;
    const checkInterval = 200;

    const intervalId = setInterval(() => {
        const bannerElement = document.getElementById(GPC_BANNER_ID);
        const elapsedTime = Date.now() - startTime;

        if (bannerElement) {
            clearInterval(intervalId);
            bannerElement.addEventListener('click', onBannerClick, true);
            return;
        }

        if (elapsedTime >= totalDuration) {
            clearInterval(intervalId);
        }

    }, checkInterval);
}

//***********************************************//

//Manipulate Support form link at the bottom of the article

document.addEventListener('DOMContentLoaded', function() {
    const articleMetadata = document.getElementById('article-metadata');
    const link = document.getElementById('support-form-link');
    if (articleMetadata && link) {
        const articleId = articleMetadata.getAttribute('data-article-id');
        const articleLocale = articleMetadata.getAttribute('data-article-locale');
        link.setAttribute('href', `https://www.roblox.com/support?articleId=${articleId}&articleLang=${articleLocale}`);
    }
});

//Contact Us footer URL parameter append article ID and article language
document.addEventListener('DOMContentLoaded', function() {
    var context = document.getElementById('article-context');
    if (!context) return; // Not an article page

    var articleId = context.dataset.articleId;
    var articleLocale = context.dataset.articleLocale;

    var link = document.querySelector('#contact-us'); // Find the element where the info needs to be appended
    if (!link) return;

    var baseUrl = link.getAttribute('href').split("?")[0];
    var url = new URL(baseUrl, window.location.origin);
    url.searchParams.set('articleId', articleId);
    url.searchParams.set('articleLang', articleLocale);
    link.href = url.toString();
});


// GEO Tagged Articles //

const GEO_RESTRICTIONS = [{
        articleId: '42152315498516', //Roblox Biometric and Facial Media Data Privacy Notice [Remove]
        sectionId: '360000007623',
        api: 'https://api.country.is/',
        isBlocked: (data) => data.country === 'KR',
        redirectUrl: 'https://en.help.roblox.com/'
    }
    /*{	
      	//Low Risk Jurisdiction
       articleId: '4412863575316',//Roblox Facial Media Capture Privacy Notice [Remove]
       sectionId: '360000007623',
       api: 'https://apis.roblox.com/guac-v2/v1/bundles/is-client-in-low-risk-jurisdiction',
       isBlocked: (data) => data.isClientInLowRiskJurisdiction === true,
       redirectUrl: 'https://en.help.roblox.com/'
     },
      {
       //High Risk Jurisdiction
       articleId: '42152315498516',//Roblox Biometric and Facial Media Data Privacy Notice [Remove]
       sectionId: '360000007623',
       api: 'https://apis.roblox.com/guac-v2/v1/bundles/is-client-in-low-risk-jurisdiction',
       isBlocked: (data) => data.isClientInLowRiskJurisdiction === false,
       redirectUrl: 'https://en.help.roblox.com/'
     }*/


    // add more objects, nothing else
];


(async function() {
    try {

        if (HelpCenter.user.role !== "anonymous") {
            // Admin/agent — do nothing
            return;
        }

        const path = window.location.pathname;

        for (const rule of GEO_RESTRICTIONS) {
            const isArticlePage = path.includes(`/articles/${rule.articleId}`);
            const isTargetSection = path.includes(`/sections/${rule.sectionId}`);

            // Not relevant → skip
            if (!isArticlePage && !isTargetSection) continue;

            const res = await fetch(rule.api);
            const data = await res.json();

            // Not blocked → skip
            if (!rule.isBlocked(data)) continue;

            /* ARTICLE SIDEBAR */
            document
                .querySelectorAll(`.collapsible-sidebar-body a[href*="/articles/${rule.articleId}"]`)
                .forEach(link => link.closest('li')?.remove());

            document.querySelectorAll(`.article-relatives a[href*="/articles/${rule.articleId}"]`)
                .forEach(link => link.closest('li')?.remove());

            document.querySelectorAll(`.recent-articles a[href*="/articles/${rule.articleId}"]`)
                .forEach(link => link.closest('li')?.remove());

            /* SECTION PAGE */
            if (isTargetSection) {
                document
                    .querySelectorAll(`a[href*="/articles/${rule.articleId}"]`)
                    .forEach(link => link.closest('li')?.remove());
            }

            /* ARTICLE PAGE */
            if (isArticlePage) {
                window.location.replace(rule.redirectUrl);
            }
        }
    } catch (e) {
        console.error(e);
    }
})();
/****************************************/


/*====================================================================================================
// Add copy URL icon and functionality to headings in articles with class "copy-url"
====================================================================================================*/
/*
document.addEventListener("DOMContentLoaded", function() {
  const articleWithCopyUrl = document.querySelector(".copy-url");
  if (articleWithCopyUrl) {
    
    const headings = articleWithCopyUrl.querySelectorAll("h1, h2, h3, h4, h5, h6");

    headings.forEach(function(heading) {
      // Create copy URL icon and add it after the heading text
      const copyUrlIcon = document.createElement("span");
      copyUrlIcon.classList.add("copy-url-icon");
      copyUrlIcon.title = "Copy URL";
      copyUrlIcon.innerHTML = "&#128279;";
      heading.appendChild(copyUrlIcon);

      // Add event listener to copy URL when icon is clicked
      copyUrlIcon.addEventListener("click", function() {
        const headingId = heading.getAttribute("id");
        const url = window.location.href;
        let urlPrefix = "";
        let urlSuffix = "";

        // Retrieve URL prefix and suffix based on whether there is a hash and/or a second hyphen
        const hashIndex = url.indexOf("#");
        const keywordIndex = url.indexOf("/articles/");
        const firstHyphenIndex = url.indexOf("-", keywordIndex + 1);
        if (hashIndex !== -1) {
          urlSuffix = url.substring(hashIndex);
          urlPrefix = url.substring(0, hashIndex);
        } else {
          if (firstHyphenIndex !== -1) {
            urlPrefix = url.substring(0, firstHyphenIndex);
            urlSuffix = url.substring(firstHyphenIndex);
          } else {
            urlPrefix = url;
            urlSuffix = "";
          }
        }

        // Append heading ID to URL suffix
        const newUrlSuffix = headingId ? "#" + headingId : "";

        // Copy URL to clipboard
        navigator.clipboard.writeText(urlPrefix + newUrlSuffix);

        // Display message
        const message = document.createElement("div");
        message.innerText = "Link copied to clipboard!";
        message.style.position = "fixed";
        message.style.left = "20px";
        message.style.bottom = "20px";
        message.style.backgroundColor = "#333";
        message.style.color = "#fff";
        message.style.padding = "10px";
        message.style.borderRadius = "5px";
        message.style.opacity = "1";
        document.body.appendChild(message);
        setTimeout(function() {
          message.style.opacity = "1";
        }, 500);
        setTimeout(function() {
          message.style.opacity = "0";
          setTimeout(function() {
            document.body.removeChild(message);
          }, 100);
        }, 3000);
      });
    });

    // Add hover state to headings to show copy URL icon
    headings.forEach(function(heading) {
      heading.addEventListener("mouseenter", function() {
        const copyUrlIcon = heading.querySelector(".copy-url-icon");
        copyUrlIcon.classList.add("copy-url-icon-visible");
      });

      heading.addEventListener("mouseleave", function() {
        const copyUrlIcon = heading.querySelector(".copy-url-icon");
        copyUrlIcon.classList.remove("copy-url-icon-visible");
      });
    });
  }
});
*/
/********************************************************************************************/

/*====================================================================================================
//Adding type attribute to lists under ordered list as per the type set in ordered list
====================================================================================================*/
/*  
 // Get all top-level ordered lists on the page
const topLevelLists = document.querySelectorAll('ol:not(ol ol)');

// Loop through each top-level ordered list
for (let i = 0; i < topLevelLists.length; i++) {
  // Get the type attribute value of the ordered list
  const olType = topLevelLists[i].getAttribute('type');

  // If the ordered list has a type attribute of "a", add type="a" to its list items
  if (olType === 'a') {
    const listItems = topLevelLists[i].querySelectorAll('li');
    for (let j = 0; j < listItems.length; j++) {
      if (listItems[j].parentNode === topLevelLists[i] && !listItems[j].hasAttribute('type')) {
        listItems[j].setAttribute('type', 'a');
      }
    }
  }
  
  // If the ordered list has a type attribute of "A", add type="A" to its list items
  if (olType === 'A') {
    const listItems = topLevelLists[i].querySelectorAll('li');
    for (let j = 0; j < listItems.length; j++) {
      if (listItems[j].parentNode === topLevelLists[i] && !listItems[j].hasAttribute('type')) {
        listItems[j].setAttribute('type', 'A');
      }
    }
  }
  
  // If the ordered list has a type attribute of "i", add type="i" to its list items
  if (olType === 'i') {
    const listItems = topLevelLists[i].querySelectorAll('li');
    for (let j = 0; j < listItems.length; j++) {
      if (listItems[j].parentNode === topLevelLists[i] && !listItems[j].hasAttribute('type')) {
        listItems[j].setAttribute('type', 'i');
      }
    }
  }

  // If the ordered list has a type attribute of "I", add type="I" to its list items
  if (olType === 'I') {
    const listItems = topLevelLists[i].querySelectorAll('li');
    for (let j = 0; j < listItems.length; j++) {
      if (listItems[j].parentNode === topLevelLists[i] && !listItems[j].hasAttribute('type')) {
        listItems[j].setAttribute('type', 'I');
      }
    }
  }
  
  // If the ordered list has a type attribute of "1", add type="1" to its list items
  if (olType === 'I') {
    const listItems = topLevelLists[i].querySelectorAll('li');
    for (let j = 0; j < listItems.length; j++) {
      if (listItems[j].parentNode === topLevelLists[i] && !listItems[j].hasAttribute('type')) {
        listItems[j].setAttribute('type', '1');
      }
    }
  }
  
}
*/
/********************************************************************************************/
/*====================================================================================================
//Custom Sidebar toc with Subheadings
====================================================================================================*/
/*  var customSidebarToc = document.getElementsByClassName('custom-sidebar-tocwithsub');

// Check if there's a custom sidebar table of contents on the page
if (customSidebarToc.length > 0) {
  // links navigate 100px above the actual section, so that the content is centered
  window.addEventListener("hashchange", function () {
    window.scroll(
      { left: window.scrollX, 
        top: window.scrollY - 100,
      });
  });

  var tocObjs = {}; // this object props are section names, values are list of subsection names
  var sectionIds = []; // stores the section ids
  var subsectionIds = []; // stores the <detail> ids    
    
  // first, grab all the main sections
  var sections = document.getElementsByClassName('article-section');

  // iterate through each section on page
  Array.from(sections).forEach(function(obj, idx) {
    // where we store the titles of the subsections in the current section
    var subsectionTitles = [];
    var subsections = obj.getElementsByClassName('blurb-heading');
    // stores the current section id
    sectionIds.push(obj.getAttribute('id'));
      
    // iterate through each subsection in current section
    Array.from(subsections).forEach(function(obj, idx) {
      // store the subsection title
      subsectionTitles.push(obj.innerHTML);
      // store the <detail> id
      subsectionIds.push(obj.parentElement.getAttribute('id'));
    });
      
    tocObjs[obj.getElementsByTagName('summary')[0].innerHTML] = subsectionTitles;
  });
    
  var ul = document.createElement('ul');
  var sectionIndex = 0;    
  var subsectionIndex = 0;
    
  for (const key in tocObjs) {
    // create the list item for section
    var li = document.createElement('li');
    li.classList.add('section-title')  
      
    // create the section link
    var a = document.createElement('a');
    a.href = '#' + sectionIds[sectionIndex];
    a.innerHTML = key;
      
    // attach link to the list item
    li.appendChild(a);

    // create another list that will store current section's subsections
    var ul2 = document.createElement('ul');

    for (const key2 in tocObjs[key]) {
      // create a list item for the subsection
      var li2 = document.createElement('li')
      li2.classList.add('blurb-title');

      // create the subsection link
      var a2 = document.createElement('a');
      a2.href = '#' + subsectionIds[subsectionIndex];
      a2.innerHTML = tocObjs[key][key2];

      // attach link to the subsection list item
      li2.appendChild(a2);
        
      // attach this list item to the current section's nested list
      ul2.appendChild(li2);
      subsectionIndex++;
    }
    // attach this sublist to section list item
    li.appendChild(ul2);
    ul.appendChild(li);
      
    // move onto next section
    sectionIndex++;
  }
    
  // add the list to our custom sidebar element
  customSidebarToc[0].appendChild(ul);
}  
  
// Highlight the active heading/subheading while scrolling
    
  $(window).scroll(function(){
    var scrollTop = $(document).scrollTop();
    var anchors = $('body').find('.article-section');
    var anchorsub = $('body').find('.blurb-heading');
  
    for (var i = 0; i < anchors.length; i++){
        if (scrollTop > $(anchors[i]).offset().top - 200 && scrollTop < $(anchors[i]).offset().top + $(anchors[i]).height() - 200) {
            if (!$('.custom-sidebar-tocwithsub ul li a[href="#' + $(anchors[i]).attr('id') + '"]').hasClass('active')) {
                $('.custom-sidebar-tocwithsub ul li a[href="#' + $(anchors[i]).attr('id') + '"]').addClass('active');
            }
        } else {
            $('.custom-sidebar-tocwithsub ul li a[href="#' + $(anchors[i]).attr('id') + '"]').removeClass('active');
        }
    }
    
    for (var i = 0; i < anchorsub.length; i++){
        if (scrollTop > $(anchorsub[i]).offset().top - 200 && scrollTop < $(anchorsub[i]).offset().top + $(anchorsub[i]).height() - 20) {
            if (!$('.custom-sidebar-tocwithsub ul li ul li a[href="#' + $(anchorsub[i]).parent().attr('id') + '"]').hasClass('active')) {
                $('.custom-sidebar-tocwithsub ul li ul li a[href="#' + $(anchorsub[i]).parent().attr('id') + '"]').addClass('active');
            }
        } else {
            $('.custom-sidebar-tocwithsub ul li ul li a[href="#' + $(anchorsub[i]).parent().attr('id') + '"]').removeClass('active');
        }
    }
});
  */
/***************************************************************************/
/*====================================================================================================
//Basic minimal table of content toc with Subheadings
====================================================================================================*/
/*// find the div with class "min-toc"
var minTocDiv = document.querySelector('.min-toc');

// create a new unordered list to hold the table of contents
var tocList = document.createElement('ul');

// remove bullet points from the unordered list
tocList.style.listStyleType = 'none';
tocList.style.columnCount = '2';

// find all the headings on the page
var headings = document.querySelectorAll('h2, h3, h4, h5, h6');

// loop through the headings and add them to the table of contents
for (var i = 0; i < headings.length; i++) {
  var heading = headings[i];

  // create a new list item for the heading
  var listItem = document.createElement('li');

  // create a link to the heading
  var link = document.createElement('a');
  link.textContent = heading.textContent;
  link.href = '#' + heading.id;

  // add the link to the list item
  listItem.appendChild(link);

  // determine the indent level based on the heading level
  var indentLevel = parseInt(heading.tagName.substring(1)) - 1;

  // set the left margin of the list item to indent it
  listItem.style.marginLeft = (indentLevel * 10) + 'px';

  // check if the current heading is a child of the min-toc div
  var currentElement = heading;
  while (currentElement.parentElement) {
    if (currentElement.parentElement === minTocDiv) {
      // add the list item to the table of contents
      tocList.appendChild(listItem);
      break;
    } else {
      currentElement = currentElement.parentElement;
    }
  }
  
  // break out of the loop if we've gone outside the min-toc div
  if (!currentElement.parentElement) {
    break;
  }
}

// add the table of contents to the div with class "min-toc" at the top
minTocDiv.insertBefore(tocList, minTocDiv.firstChild);
*/
/*
//With SPACE after H2
// find the div with class "min-toc"
var minTocDiv = document.querySelector('.min-toc');

// create a new unordered list to hold the table of contents
var tocList = document.createElement('ul');

// remove bullet points from the unordered list
tocList.style.listStyleType = 'none';
tocList.style.columnCount = '2';

// find all the headings on the page
var headings = document.querySelectorAll('h2, h3, h4, h5, h6');

// loop through the headings and add them to the table of contents
var lastH2 = null;
for (var i = 0; i < headings.length; i++) {
  var heading = headings[i];

  // create a new list item for the heading
  var listItem = document.createElement('li');

  // create a link to the heading
  var link = document.createElement('a');
  link.textContent = heading.textContent;
  link.href = '#' + heading.id;

  // add the link to the list item
  listItem.appendChild(link);

  // determine the indent level based on the heading level
  var indentLevel = parseInt(heading.tagName.substring(1)) - 1;

  // set the left margin of the list item to indent it
  listItem.style.marginLeft = (indentLevel * 10) + 'px';

  // check if the current heading is a child of the min-toc div
  var currentElement = heading;
  while (currentElement.parentElement) {
    if (currentElement.parentElement === minTocDiv) {
      // add the list item to the table of contents
      tocList.appendChild(listItem);
      break;
    } else {
      currentElement = currentElement.parentElement;
    }
  }

  // update lastH2 if we encounter a new one
  if (heading.tagName === 'H2') {
    lastH2 = heading;
  }

  // if this heading is a subheading and the last H2 is not null,
  // check if it's the last subheading under the last H2
  if (lastH2 !== null && heading.tagName !== 'H2') {
    var nextHeading = headings[i + 1];
    if (nextHeading === undefined || nextHeading.tagName === 'H2') {
      // insert a blank list item after the last subheading under the last H2
      var blankListItem = document.createElement('li');
      blankListItem.innerHTML = '&nbsp;';
      tocList.appendChild(blankListItem);
    }
  }
  
  // break out of the loop if we've gone outside the min-toc div
  if (!currentElement.parentElement) {
    break;
  }
}

// add the table of contents to the div with class "min-toc" at the top
minTocDiv.insertBefore(tocList, minTocDiv.firstChild);
*/

/**************************************************************************/

/*====================================================================================================
====================================================================================================*/