%=============================================================================
function controls = ti92ConfigureTransformOperation(controls)
  operation = char(controls.transformOperation.Value);
  symbolic = any(strcmp(operation, {'Laplace transform', 'Inverse Laplace', ...
  'Fourier transform', 'Inverse Fourier'}));
  binary = any(strcmp(operation, {'Convolution', 'Cross-correlation', ...
  'Circular convolution'}));
  sampleRate = any(strcmp(operation, {'One-sided spectrum', ...
  'Windowed spectrum', 'Spectral summary'}));
  windowed = any(strcmp(operation, {'Moving average', 'RMS envelope'}));

  if symbolic
    controls.transformALabel.Text = 'Expression';
    controls.transformBLabel.Text = 'Variable';
    controls.transformB.Enable = 'on';
    controls.transformParameterLabel.Text = '';
    controls.transformParameter.Enable = 'off';
  else
    controls.transformALabel.Text = 'Signal A';
    controls.transformBLabel.Text = 'Signal B';
    controls.transformB.Enable = ti92TransformOnOff(binary);
    controls.transformParameter.Enable = ti92TransformOnOff(sampleRate || windowed || ...
    any(strcmp(operation, {'Circular convolution', 'Circular shift'})));
    controls.transformParameterLabel.Text = ti92TransformParameterLabel(operation);
  end
end

function value = ti92TransformOnOff(condition)
  if condition
    value = 'on';
  else
    value = 'off';
  end
end

function label = ti92TransformParameterLabel(operation)
  if any(strcmp(operation, {'One-sided spectrum', 'Windowed spectrum', ...
      'Spectral summary'}))
    label = 'Hz';
  elseif any(strcmp(operation, {'Moving average', 'RMS envelope'}))
    label = 'Win';
  elseif strcmp(operation, 'Circular convolution')
    label = 'N';
  elseif strcmp(operation, 'Circular shift')
    label = 'Shift';
  else
    label = '';
  end
end
%=============================================================================
