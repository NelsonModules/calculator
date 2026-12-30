%=============================================================================
function result = ti92OdeEnergyDrift(yValues)
  energy = sum(abs(yValues).^2, 2);
  initial = energy(1);
  absoluteDrift = energy(end) - initial;
  maximumDeviation = max(abs(energy - initial));
  if initial == 0
    relativeDrift = NaN;
  else
    relativeDrift = absoluteDrift / initial;
  end
  result = struct('initialEnergy', initial, 'finalEnergy', energy(end), ...
  'absoluteDrift', absoluteDrift, 'maximumDeviation', maximumDeviation, ...
  'relativeDrift', relativeDrift);
end
%=============================================================================
