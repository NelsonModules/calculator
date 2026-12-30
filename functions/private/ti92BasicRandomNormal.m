%=============================================================================
function output = ti92BasicRandomNormal(meanValue, deviation)
  if nargin ~= 2 || ~isnumeric(meanValue) || ~isscalar(meanValue) || ...
      ~isreal(meanValue) || ~isfinite(meanValue) || ~isnumeric(deviation) || ...
      ~isscalar(deviation) || ~isreal(deviation) || ~isfinite(deviation) || deviation < 0
    error('calculator:Ti:randomNormal', 'randNorm requires a finite mean and nonnegative standard deviation.');
  end
  output = double(meanValue) + double(deviation) * randn();
end
%=============================================================================
