(function () {
  'use strict';

  var header = document.querySelector('.site-header');
  var toggle = document.querySelector('.nav-toggle');
  var nav = document.querySelector('.main-nav');

  function onScroll() {
    if (header) header.classList.toggle('scrolled', window.scrollY > 8);
  }
  window.addEventListener('scroll', onScroll);
  onScroll();

  if (toggle && nav) {
    toggle.addEventListener('click', function () {
      nav.classList.toggle('open');
      toggle.classList.toggle('active');
      toggle.setAttribute('aria-expanded', nav.classList.contains('open') ? 'true' : 'false');
    });
    nav.querySelectorAll('a').forEach(function (link) {
      link.addEventListener('click', function () {
        nav.classList.remove('open');
        toggle.classList.remove('active');
      });
    });
  }

  var newsletter = document.querySelector('.newsletter-form');
  if (newsletter) {
    newsletter.addEventListener('submit', function (e) {
      e.preventDefault();
      var email = newsletter.querySelector('input[type="email"]');
      var note = newsletter.parentElement.querySelector('.form-success');
      if (email && email.value.trim()) {
        newsletter.style.display = 'none';
        if (note) {
          note.style.display = 'block';
          note.textContent = 'Thank you for subscribing to Simply Tasty! Check your inbox for delicious recipes.';
        }
      }
    });
  }

  var contact = document.querySelector('.contact-form');
  if (contact) {
    contact.addEventListener('submit', function (e) {
      e.preventDefault();
      var note = contact.querySelector('.form-success');
      if (note) {
        note.style.display = 'block';
        note.textContent = 'Thanks for your message! We will get back to you soon.';
      }
      contact.querySelectorAll('input, textarea').forEach(function (f) { f.value = ''; });
    });
  }

  var filters = document.querySelectorAll('.filter-btn');
  var cards = document.querySelectorAll('[data-category]');
  if (filters.length && cards.length) {
    filters.forEach(function (btn) {
      btn.addEventListener('click', function () {
        filters.forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        var target = btn.getAttribute('data-filter');
        cards.forEach(function (card) {
          var show = target === 'all' || card.getAttribute('data-category') === target;
          card.style.display = show ? '' : 'none';
        });
      });
    });
  }

  var jumpBtn = document.getElementById('jump-to-recipe');
  var recipeContent = document.getElementById('recipe-content');
  if (jumpBtn && recipeContent) {
    jumpBtn.addEventListener('click', function () {
      recipeContent.scrollIntoView({ behavior: 'smooth' });
    });
  }
})();
