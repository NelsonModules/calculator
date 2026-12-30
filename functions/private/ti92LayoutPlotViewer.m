%=============================================================================
function ti92LayoutPlotViewer(viewer)
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  data = viewer.UserData;
  width = viewer.Position(3);
  height = viewer.Position(4);
  imageControl = findall(viewer, 'Tag', 'ti92PlotImage');
  if strcmp(data.Kind, 'graph')
    imageControl.Position = [10 80 max(1, width - 20) max(1, height - 90)];
    ti92LayoutGraphControls(viewer, width);
  elseif strcmp(data.Kind, 'surface')
    imageControl.Position = [10 70 max(1, width - 20) max(1, height - 80)];
    ti92LayoutSurfaceControls(viewer, width);
  else
    imageControl.Position = [10 50 max(1, width - 20) max(1, height - 60)];
    saveButton = findall(viewer, 'Tag', 'ti92PlotSave');
    saveButton.Position = [max(10, width - 120) 14 100 28];
  end
end

function ti92LayoutGraphControls(viewer, width)
  traceLabel = findall(viewer, 'Tag', 'ti92TraceLabel');
  traceLabel.Position = [12 47 min(190, max(80, width - 478)) 22];
  widths = [34 34 54 44 68 68 58];
  x = max(104, width - 554);
  for k = 1:numel(widths)
    control = findall(viewer, 'Tag', ['ti92GraphAction', num2str(k)]);
    control.Position = [x 45 widths(k) 28];
    x = x + widths(k) + 4;
  end
  saveButton = findall(viewer, 'Tag', 'ti92PlotSave');
  saveButton.Position = [x 45 54 28];
  csvButton = findall(viewer, 'Tag', 'ti92PlotCsv');
  csvButton.Position = [x + 58 45 54 28];
end

function ti92LayoutSurfaceControls(viewer, width)
  x = max(10, (width - 498) / 2);
  for k = 1:5
    control = findall(viewer, 'Tag', ['ti92SurfaceAction', num2str(k)]);
    control.Position = [x 36 70 28];
    x = x + 78;
  end
  saveButton = findall(viewer, 'Tag', 'ti92PlotSave');
  saveButton.Position = [x + 8 36 100 28];
end
%=============================================================================
