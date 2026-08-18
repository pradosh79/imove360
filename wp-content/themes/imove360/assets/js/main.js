document.addEventListener('DOMContentLoaded', function () {

	// Mobile menu toggle
	var toggle = document.querySelector('.mobile-menu-toggle');
	var nav = document.querySelector('.main-navigation');
	if (toggle && nav) {
		toggle.addEventListener('click', function () {
			nav.classList.toggle('open');
			var expanded = toggle.getAttribute('aria-expanded') === 'true';
			toggle.setAttribute('aria-expanded', String(!expanded));
		});
	}

	// Header search dropdown toggle
	var searchToggle = document.querySelector('.search-toggle');
	var searchDropdown = document.querySelector('.search-dropdown');
	if (searchToggle && searchDropdown) {
		searchToggle.addEventListener('click', function (e) {
			e.stopPropagation();
			var isOpen = searchDropdown.classList.toggle('open');
			searchToggle.setAttribute('aria-expanded', String(isOpen));
			if (isOpen) {
				var input = searchDropdown.querySelector('input[type="search"]');
				if (input) input.focus();
			}
		});
		document.addEventListener('click', function (e) {
			if (!searchDropdown.contains(e.target) && e.target !== searchToggle) {
				searchDropdown.classList.remove('open');
				searchToggle.setAttribute('aria-expanded', 'false');
			}
		});
	}

	// FAQ accordion
	document.querySelectorAll('.faq-item').forEach(function (item) {
		var question = item.querySelector('.faq-question');
		if (!question) return;
		question.addEventListener('click', function () {
			var wasOpen = item.classList.contains('open');
			document.querySelectorAll('.faq-item.open').forEach(function (openItem) {
				openItem.classList.remove('open');
				var q = openItem.querySelector('.faq-question');
				if (q) q.setAttribute('aria-expanded', 'false');
			});
			if (!wasOpen) {
				item.classList.add('open');
				question.setAttribute('aria-expanded', 'true');
			}
		});
	});
});
