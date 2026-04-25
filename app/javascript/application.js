// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// フラッシュメッセージの自動消去
document.addEventListener("turbo:load", function() {
  const flashMessages = document.querySelectorAll('.flash-message');
  flashMessages.forEach(function(message) {
    setTimeout(function() {
      message.style.transition = 'opacity 0.5s';
      message.style.opacity = '0';
      setTimeout(function() {
        message.remove();
      }, 500);
    }, 3000); // 3秒後にフェードアウト開始
  });
});

// ページ読み込み時のフェードインアニメーション
document.addEventListener("turbo:load", function() {
  // メインコンテンツをフェードイン
  const mainContent = document.querySelector('main');
  if (mainContent) {
    mainContent.style.opacity = '0';
    mainContent.style.transform = 'translateY(10px)';
    mainContent.style.transition = 'opacity 0.6s ease-out, transform 0.6s ease-out';
    
    setTimeout(function() {
      mainContent.style.opacity = '1';
      mainContent.style.transform = 'translateY(0)';
    }, 50);
  }

  // カード要素を順番にスライドイン
  const cards = document.querySelectorAll('.animate-slide-up');
  cards.forEach(function(card, index) {
    card.style.opacity = '0';
    card.style.transform = 'translateY(20px)';
    card.style.transition = 'opacity 0.5s ease-out, transform 0.5s ease-out';
    
    setTimeout(function() {
      card.style.opacity = '1';
      card.style.transform = 'translateY(0)';
    }, 100 + (index * 100)); // 順番に遅延して表示
  });
});
