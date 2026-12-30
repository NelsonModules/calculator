%=============================================================================
function controls = ti92ConfigureCalculusOperation(controls)
  operation = char(controls.calculusOperation.Value);
  label = ti92CalculusParameterLabel(operation);
  controls.calculusParameterLabel.Text = label;
  if isempty(label)
    controls.calculusParameter.Enable = 'off';
  else
    controls.calculusParameter.Enable = 'on';
  end
end

function label = ti92CalculusParameterLabel(operation)
  if strcmp(operation, 'Nth derivative')
    label = 'Order';
  elseif any(strcmp(operation, {'All roots in range', 'Stationary points', ...
      'Inflection points', 'Function table', 'Derivative table', ...
      'Cumulative integral'}))
    label = 'Points';
  elseif strcmp(operation, 'Taylor coefficients')
    label = 'Order';
  elseif strcmp(operation, 'Taylor value')
    label = '[n x]';
  elseif strcmp(operation, 'Newton iterations')
    label = 'Steps';
  elseif strcmp(operation, 'Fourier coefficients')
    label = 'Terms';
  else
    label = '';
  end
end
%=============================================================================
