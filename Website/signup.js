document.addEventListener('DOMContentLoaded', function() {
  const form = document.getElementById('signupForm');
  const steps = document.querySelectorAll('.form-step');
  const nextButtons = document.querySelectorAll('.next-btn');
  const backButtons = document.querySelectorAll('.back-btn');
  let currentStep = 0;

  // Show first step initially
  showStep(currentStep);

  // Next button functionality
  nextButtons.forEach(button => {
      button.addEventListener('click', function() {
          if (validateStep(currentStep)) {
              currentStep++;
              showStep(currentStep);
          }
      });
  });

  // Back button functionality
  backButtons.forEach(button => {
      button.addEventListener('click', function() {
          currentStep--;
          showStep(currentStep);
      });
  });

  // Password strength indicator
  const passwordInput = document.getElementById('password');
  const strengthBar = document.querySelector('.strength-bar');
  const strengthText = document.querySelector('.strength-text');

  passwordInput.addEventListener('input', function() {
      const strength = calculatePasswordStrength(this.value);
      updateStrengthIndicator(strength);
  });

  // Form submission
  form.addEventListener('submit', function(e) {
      e.preventDefault();
      
      if (validateStep(currentStep)) {
          // Simulate form submission
          const submitBtn = document.querySelector('.submit-btn');
          submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating Account...';
          submitBtn.disabled = true;
          
          // In a real app, you would send data to your server here
          setTimeout(() => {
              alert('Account created successfully! Redirecting to dashboard...');
              // window.location.href = "/dashboard";
          }, 1500);
      }
  });

  // Show current step
  function showStep(stepIndex) {
      steps.forEach((step, index) => {
          step.classList.toggle('active', index === stepIndex);
      });
  }

  // Validate current step
  function validateStep(stepIndex) {
      let isValid = true;
      const currentStep = steps[stepIndex];
      const inputs = currentStep.querySelectorAll('input[required]');

      inputs.forEach(input => {
          const errorMessage = input.parentElement.querySelector('.error-message');
          
          if (!input.value.trim()) {
              showError(input, 'This field is required');
              isValid = false;
          } else if (input.type === 'email' && !validateEmail(input.value)) {
              showError(input, 'Please enter a valid email');
              isValid = false;
          } else if (input.id === 'password' && input.value.length < 8) {
              showError(input, 'Password must be at least 8 characters');
              isValid = false;
          } else if (input.id === 'confirmPassword' && 
                    input.value !== document.getElementById('password').value) {
              showError(input, 'Passwords do not match');
              isValid = false;
          } else {
              clearError(input);
          }
      });

      return isValid;
  }

  // Helper functions
  function showError(input, message) {
      const errorMessage = input.parentElement.querySelector('.error-message');
      input.style.borderColor = 'var(--error)';
      errorMessage.textContent = message;
      errorMessage.style.display = 'block';
  }

  function clearError(input) {
      const errorMessage = input.parentElement.querySelector('.error-message');
      input.style.borderColor = '';
      errorMessage.style.display = 'none';
  }

  function validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return re.test(email);
  }

  function calculatePasswordStrength(password) {
      let strength = 0;
      
      // Length contributes up to 50%
      strength += Math.min(password.length / 16 * 50, 50);
      
      // Character variety contributes up to 50%
      const hasLower = /[a-z]/.test(password);
      const hasUpper = /[A-Z]/.test(password);
      const hasNumber = /\d/.test(password);
      const hasSpecial = /[^a-zA-Z0-9]/.test(password);
      
      const varietyCount = [hasLower, hasUpper, hasNumber, hasSpecial].filter(Boolean).length;
      strength += (varietyCount / 4) * 50;
      
      return Math.min(Math.floor(strength), 100);
  }

  function updateStrengthIndicator(strength) {
      const bar = strengthBar.querySelector('::after') || strengthBar;
      let color, text;
      
      if (strength < 30) {
          color = '#ef4444'; // red
          text = 'Weak';
      } else if (strength < 70) {
          color = '#f59e0b'; // amber
          text = 'Moderate';
      } else {
          color = '#10b981'; // emerald
          text = 'Strong';
      }
      
      strengthBar.style.setProperty('--strength-color', color);
      strengthBar.querySelector('::after').style.width = `${strength}%`;
      strengthBar.querySelector('::after').style.backgroundColor = color;
      strengthText.textContent = text;
      strengthText.style.color = color;
  }
});