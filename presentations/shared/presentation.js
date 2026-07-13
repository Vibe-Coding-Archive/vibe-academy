// presentations/shared/presentation.js
// 외부 라이브러리 없이 동작하는 슬라이드 키보드 이동 스크립트

(function () {
  var slides;
  var currentIndex = 0;

  function init() {
    slides = Array.from(document.querySelectorAll('.slide'));
    if (slides.length === 0) return;

    slides.forEach(function (slide) {
      slide.classList.remove('active');
    });
    showSlide(0);

    document.addEventListener('keydown', handleKey);
  }

  function showSlide(index) {
    if (index < 0 || index >= slides.length) return;
    slides[currentIndex].classList.remove('active');
    currentIndex = index;
    slides[currentIndex].classList.add('active');
  }

  function handleKey(e) {
    switch (e.key) {
      case 'ArrowRight':
      case 'PageDown':
        showSlide(currentIndex + 1);
        break;
      case 'ArrowLeft':
      case 'PageUp':
        showSlide(currentIndex - 1);
        break;
      case 'Home':
        showSlide(0);
        break;
      case 'End':
        showSlide(slides.length - 1);
        break;
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
