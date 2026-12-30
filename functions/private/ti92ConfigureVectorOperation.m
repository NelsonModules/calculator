%=============================================================================
function controls = ti92ConfigureVectorOperation(controls)
  operation = char(controls.vectorOperation.Value);
  if any(strcmp(operation, {'Rotate 2D A', 'Rotate 3D A around B'}))
    controls.vectorParameterLabel.Text = 'Angle';
    controls.vectorParameter.Enable = 'on';
  elseif strcmp(operation, 'Complex roots')
    controls.vectorParameterLabel.Text = 'Order';
    controls.vectorParameter.Enable = 'on';
  else
    controls.vectorParameterLabel.Text = 'Param';
    controls.vectorParameter.Enable = 'off';
  end
end
%=============================================================================
