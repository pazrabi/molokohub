(function () {
  var tabs = Array.prototype.slice.call(document.querySelectorAll('.tab'));
  var names = tabs.map(function (t) { return t.dataset.tab; });

  function show(name) {
    if (names.indexOf(name) < 0) name = names[0];
    tabs.forEach(function (t) {
      var on = t.dataset.tab === name;
      t.classList.toggle('active', on);
      t.setAttribute('aria-current', on ? 'page' : 'false');
    });
    names.forEach(function (n) {
      var f = document.getElementById(n);
      var on = n === name;
      f.hidden = !on;
      if (on && !f.src) f.src = f.dataset.src; // панель грузится при первом открытии, дальше живёт в фоне
    });
    try { localStorage.setItem('molokohub.tab', name); } catch (e) {}
    document.title = 'molokohub';
  }

  tabs.forEach(function (t) {
    t.addEventListener('click', function () {
      history.replaceState(null, '', '#' + t.dataset.tab);
      show(t.dataset.tab);
    });
  });
  window.addEventListener('hashchange', function () { show(location.hash.slice(1)); });

  var start = location.hash.slice(1);
  if (!start) { try { start = localStorage.getItem('molokohub.tab') || ''; } catch (e) {} }
  show(start);
})();
