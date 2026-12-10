// The docs sidebar is taller than most windows: scrolls it to show the
// link to the page being read, on load and after each navigation.
function showCurrent() {
  const rail = document.querySelector(".docs-nav");
  const here = location.pathname.replace(/\/?$/, "/");
  const link = rail?.querySelector(`a[href="${here}"]`);
  if (!link || rail.scrollHeight <= rail.clientHeight) return;
  const { top, bottom } = link.getBoundingClientRect();
  const box = rail.getBoundingClientRect();
  if (top < box.top || bottom > box.bottom) {
    rail.scrollTop += top - box.top - rail.clientHeight / 2;
  }
}

showCurrent();
document.addEventListener("tola:navigate", showCurrent);
