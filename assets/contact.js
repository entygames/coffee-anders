const form = document.querySelector('#contact-form');
const status = document.querySelector('#form-status');
const fields = [...form.querySelectorAll('input, textarea')];

function validate(field) {
  field.setCustomValidity('');
  const length = field.value.trim().length;
  let message = '';
  if (!length) {
    message = 'Completa este campo.';
  } else if (field.validity.typeMismatch) {
    message = 'Escribe un correo válido, como nombre@ejemplo.com.';
  } else if (field.minLength > 0 && length < field.minLength) {
    message = `Escribe al menos ${field.minLength} caracteres.`;
  } else if (field.maxLength > 0 && length > field.maxLength) {
    message = `Usa hasta ${field.maxLength} caracteres.`;
  }
  field.setCustomValidity(message);
  field.setAttribute('aria-invalid', String(Boolean(message)));
  document.getElementById(`${field.id}-error`).textContent = message;
  return !message;
}

form.addEventListener('submit', event => {
  event.preventDefault();
  const invalid = fields.filter(field => !validate(field));
  if (invalid.length) {
    status.textContent = 'Revisa los campos indicados.';
    invalid[0].focus();
    return;
  }
  status.textContent = 'Validación completada. Este formulario de demostración no envía mensajes.';
  form.reset();
});

for (const field of fields) {
  field.addEventListener('input', () => {
    status.textContent = '';
    if (field.hasAttribute('aria-invalid')) validate(field);
  });
}
// Submit events run our accessible validation when JavaScript is available.
form.noValidate = true;
