%=============================================================================
function controls = ti92ConfigureTableMode(controls, mode)
  if strcmp(mode, 'Manual')
    visibility = 'on';
    rangeVisibility = 'off';
    controls.tableGenerateButton.Visible = 'off';
  else
    visibility = 'off';
    rangeVisibility = 'on';
    controls.tableGenerateButton.Visible = 'on';
  end
  controls.tableManualLabel.Visible = visibility;
  controls.tableManualX.Visible = visibility;
  controls.tableManualAdd.Visible = visibility;
  controls.tableManualClear.Visible = visibility;
  for k = 1:numel(controls.tableRangeLabels)
    controls.tableRangeLabels{k}.Visible = rangeVisibility;
  end
  controls.tableStart.Visible = rangeVisibility;
  controls.tableEnd.Visible = rangeVisibility;
  controls.tableStep.Visible = rangeVisibility;
end
%=============================================================================
