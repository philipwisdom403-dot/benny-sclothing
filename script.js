const filterButtons = document.querySelectorAll('.filter-btn');
const cards = document.querySelectorAll('.product-card');
const form = document.getElementById('measurement-form');
const stepElements = document.querySelectorAll('.form-step');
const prevButton = document.getElementById('prev-step');
const nextButton = document.getElementById('next-step');
const stepIndicator = document.getElementById('step-indicator');
const stepTitle = document.getElementById('step-title');
const measurementOutput = document.getElementById('measurement-output');
const unitButtons = document.querySelectorAll('.unit-option');
const wearerRadios = document.querySelectorAll('input[name="wearer-type"]');
const underbustField = document.getElementById('underbust-field');
const sleeveOptions = document.querySelectorAll('.option-pill');
const contactForm = document.getElementById('contact-form');
const contactStatus = document.getElementById('contact-status');

const stepTitles = [
  'Profile & preferred fit',
  'Upper body core',
  'Arms & sleeves',
  'Lower body & waist',
  'Photo reference & notes'
];

let currentStep = 0;
let selectedUnit = 'in';

const statuses = [
  'Your piece is currently being cut and prepped for sewing.',
  'The garment is now in sewing with quality checks underway.',
  'Your order is ready for a fitting appointment and final adjustments.',
  'Your order has been dispatched and is on its way to you.'
];

filterButtons.forEach((button) => {
  button.addEventListener('click', () => {
    filterButtons.forEach((item) => item.classList.remove('active'));
    button.classList.add('active');

    const filter = button.dataset.filter;
    cards.forEach((card) => {
      const matches = filter === 'all' || card.dataset.category === filter;
      card.classList.toggle('hide', !matches);
    });
  });
});

function showStep(index) {
  stepElements.forEach((step, idx) => {
    step.classList.toggle('active', idx === index);
  });
  currentStep = index;
  stepIndicator.textContent = `Step ${currentStep + 1} of ${stepElements.length}`;
  stepTitle.textContent = stepTitles[currentStep];
  prevButton.disabled = currentStep === 0;
  nextButton.textContent = currentStep === stepElements.length - 1 ? 'Submit' : 'Next';
}

function updateUnderbustField() {
  const selected = document.querySelector('input[name="wearer-type"]:checked')?.value;
  underbustField.classList.toggle('hidden', selected !== 'women');
}

function clearActiveSleeveCards() {
  sleeveOptions.forEach((option) => option.classList.remove('active'));
}

function setActiveSleeveCard(radio) {
  const card = radio.closest('.option-pill');
  if (card) {
    clearActiveSleeveCards();
    card.classList.add('active');
  }
}

unitButtons.forEach((button) => {
  button.addEventListener('click', () => {
    unitButtons.forEach((item) => item.classList.remove('active'));
    button.classList.add('active');
    selectedUnit = button.dataset.unit;
  });
});

wearerRadios.forEach((radio) => {
  radio.addEventListener('change', updateUnderbustField);
});

sleeveOptions.forEach((option) => {
  const radio = option.querySelector('input[type="radio"]');
  radio.addEventListener('change', () => setActiveSleeveCard(radio));
});

prevButton.addEventListener('click', () => {
  if (currentStep > 0) showStep(currentStep - 1);
});

nextButton.addEventListener('click', () => {
  if (currentStep < stepElements.length - 1) {
    showStep(currentStep + 1);
    return;
  }

  const profileName = document.getElementById('profile-name').value.trim();
  const garmentCategory = document.getElementById('garment-category').value;
  const fitPreference = document.querySelector('input[name="fit-preference"]:checked').value;
  const wearerType = document.querySelector('input[name="wearer-type"]:checked').value;
  const shoulderWidth = document.getElementById('shoulder-width').value;
  const chestBust = document.getElementById('chest-bust').value;
  const underbust = document.getElementById('underbust').value;
  const topLength = document.getElementById('top-length').value;
  const neckCircumference = document.getElementById('neck-circumference').value;
  const sleeveType = document.querySelector('input[name="sleeve-length-type"]:checked').value;
  const sleeveLength = document.getElementById('sleeve-length').value;
  const bicep = document.getElementById('bicep').value;
  const wrist = document.getElementById('wrist').value;
  const naturalWaist = document.getElementById('natural-waist').value;
  const hips = document.getElementById('hips').value;
  const lowerLength = document.getElementById('lower-length').value;
  const inseam = document.getElementById('inseam').value;
  const thigh = document.getElementById('thigh').value;
  const ankle = document.getElementById('ankle').value;
  const notes = document.getElementById('custom-notes').value.trim();
  const lockProfile = document.getElementById('save-profile').checked;

  measurementOutput.textContent = `Saved profile “${profileName}” using ${selectedUnit} for ${garmentCategory.replace(/\b\w/g, (m) => m.toUpperCase())}. Fit preference: ${fitPreference}. ${lockProfile ? 'Profile locked for instant re-ordering.' : 'Profile saved without locking.'}`;
  form.reset();
  updateUnderbustField();
  showStep(0);
});

form.addEventListener('submit', (event) => {
  event.preventDefault();
});

if (contactForm) {
  contactForm.addEventListener('submit', (event) => {
    event.preventDefault();
    contactStatus.textContent = 'Sending your order...';

    const formData = new FormData(contactForm);
    fetch(contactForm.action, {
      method: contactForm.method,
      body: formData,
      headers: {
        Accept: 'application/json',
      },
    })
      .then((response) => {
        if (response.ok) {
          contactStatus.textContent = 'Order submitted successfully. Thank you!';
          contactForm.reset();
        } else {
          contactStatus.textContent = 'Unable to send your order. Please try again.';
        }
      })
      .catch(() => {
        contactStatus.textContent = 'Unable to send your order. Please try again.';
      });
  });
}

if ('serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('/sw.js').catch(() => {
      console.info('Service worker registration skipped in this preview.');
    });
  });
}

showStep(0);
