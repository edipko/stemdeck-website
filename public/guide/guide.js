// Screenshots that have not been captured yet render as a hatched
// placeholder box instead of a broken-image icon.
document.querySelectorAll('figure img').forEach(function (img) {
  img.addEventListener('error', function () {
    img.classList.add('missing-shot');
    img.alt = 'Screenshot coming soon: ' + img.alt;
  });
});
