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
