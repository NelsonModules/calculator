%=============================================================================
function result = ti92CircularConvolution(a, b, count)
  paddedA = zeros(1, count);
  paddedB = zeros(1, count);
  paddedA(1:numel(a)) = a;
  paddedB(1:numel(b)) = b;
  result = ti92RealIfClose(ifft(fft(paddedA) .* fft(paddedB)));
end
%=============================================================================
