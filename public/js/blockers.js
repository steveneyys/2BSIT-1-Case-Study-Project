'use strict';

// When a soft delete is refused, the server lists the records in the way (keys only). This draws them as links to the page
// where each one can be soft deleted first. Nothing is deleted automatically. All text goes in with textContent.
// Used by the delete dialogs of Customers, Products, Departments, Jobs, Employees and Sales.
function renderBlockers(box, blockers) {
  if (!box) return;
  box.replaceChildren();
  if (!Array.isArray(blockers) || !blockers.length) return;
  const intro = document.createElement('p');
  intro.className = 'blockers-intro';
  intro.textContent = 'Find these records and soft delete them first, then delete again:';
  box.append(intro);
  for (const g of blockers) {
    const h = document.createElement('div');
    h.className = 'blockers-group';
    h.textContent = g.label;
    const ul = document.createElement('ul');
    ul.className = 'blockers-list';
    for (const it of g.items || []) {
      const li = document.createElement('li');
      const a = document.createElement('a');
      a.href = it.href;
      a.textContent = it.text;
      a.setAttribute('aria-label', `Find ${it.text}`);
      li.append(a);
      ul.append(li);
    }
    if (g.more > 0) {
      const li = document.createElement('li');
      li.className = 'muted';
      li.textContent = `and ${g.more} more`;
      ul.append(li);
    }
    box.append(h, ul);
  }
}
window.renderBlockers = renderBlockers;
