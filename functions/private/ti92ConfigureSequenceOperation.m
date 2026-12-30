%=============================================================================
function controls = ti92ConfigureSequenceOperation(controls)
  operation = char(controls.sequenceOperation.Value);
  active = {'Find first >= target', 'Find nearest target', ...
  'Linear recurrence fit', 'Polynomial model'};
  labels = {'Target', 'Target', 'Order', 'Degree'};
  index = find(strcmp(operation, active), 1);
  if isempty(index)
    controls.sequenceParameterLabel.Text = 'p';
    controls.sequenceParameter.Enable = 'off';
  else
    controls.sequenceParameterLabel.Text = labels{index};
    controls.sequenceParameter.Enable = 'on';
  end
end
%=============================================================================
