const specialBtn = document.getElementById('specialBtn');
const specialMessage = document.getElementById('specialMessage');

specialBtn.addEventListener('click', function () {
  const isVisible = specialMessage.textContent !== '';

  specialMessage.textContent = isVisible
    ? ''
    : "Today's Special: Warm Cinnamon Rolls with Cream Cheese Glaze - $4.00!";
  specialBtn.setAttribute('aria-expanded', String(!isVisible));
});