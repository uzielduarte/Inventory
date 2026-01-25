// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener("turbo:load", () => {
    const productSelect = document.getElementById("product-select");
    const priceField = document.getElementById("price-field");

    if (productSelect && priceField) {
        productSelect.addEventListener("change", (e) => {
            const prices = JSON.parse(productSelect.dataset.prices);
            const selectedId = e.target.value;

            if(prices[selectedId]) {
                priceField.value = prices[selectedId];
            } else {
                priceField.value = "";
            }
        });
    }
});