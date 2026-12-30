%=============================================================================
function result = ti92CalculusFourier(fn, lower, upper, terms)
  terms = ti92CalculusCount(terms, 0, 50, 'Fourier terms');
  period = upper - lower;
  result = zeros(terms + 1, 3);
  result(1, :) = [0, 2 * integral(fn, lower, upper) / period, 0];
  for k = 1:terms
    omega = 2 * pi * k / period;
    cosine = integral(@(value) fn(value) .* ...
    cos(omega * (value - lower)), lower, upper);
    sine = integral(@(value) fn(value) .* ...
    sin(omega * (value - lower)), lower, upper);
    result(k + 1, :) = [k 2 * cosine / period 2 * sine / period];
  end
end
%=============================================================================
