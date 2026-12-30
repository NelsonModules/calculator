%=============================================================================
function controls = ti92ConfigureSplitControls(controls)
  enabled = ~strcmp(char(controls.modeSplitMode.Value), 'FULL');
  value = 'off';
  if enabled
    value = 'on';
  end
  controls.modeSplitRatio.Enable = value;
  controls.modeSplitApp2.Enable = value;
  controls.modeSplitSwitch.Enable = value;
  if enabled
    controls.modeSplitStatus.Text = 'Choose two applications and apply.';
  else
    controls.modeSplitStatus.Text = 'Full-screen application.';
  end
end
%=============================================================================
