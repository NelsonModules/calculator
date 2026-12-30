%=============================================================================
function controls = ti92ConfigureInferenceMode(controls)
  [hint, usesParameters] = ti92InferenceHint(controls.inferenceMode.Value);
  controls.inferenceHint.Text = hint;
  if usesParameters
    controls.inferenceParameter.Enable = 'on';
  else
    controls.inferenceParameter.Enable = 'off';
  end
end
%=============================================================================
