%=============================================================================
function [viewer, imageControl, traceLabel] = ti92CreatePlotViewer(mainFigure, position, kind)
  [name, tag] = ti92PlotViewerIdentity(kind);
  viewer = figure('Name', name, 'NumberTitle', 'off', 'MenuBar', 'none', ...
  'Visible', mainFigure.Visible, 'Position', position, ...
  'Color', [0.06 0.07 0.07], 'Tag', tag);
  viewer.HandleVisibility = 'on';
  viewer.UserData = struct('MainFigure', mainFigure, 'Kind', kind, ...
  'ResizeTimer', [], 'ResizeBusy', false, ...
  'ZoomBoxActive', false, 'ZoomBoxFirst', []);
  blank = uint8(255 * ones(240, 320, 3));
  imageControl = uicontrol(viewer, 'Style', 'pushbutton', 'String', '', ...
  'CData', blank, 'Tag', 'ti92PlotImage');
  traceLabel = [];
  if strcmp(kind, 'graph')
    traceLabel = ti92CreateGraphControls(viewer);
    imageControl.Callback = @ti92GraphImageClicked;
    viewer.WindowKeyPressFcn = @ti92GraphFigureKeyPress;
  elseif strcmp(kind, 'surface')
    ti92CreateSurfaceControls(viewer);
    viewer.WindowKeyPressFcn = @ti92SurfaceFigureKeyPress;
  else
    ti92CreateStatisticsControls(viewer);
  end
  viewer.SizeChangedFcn = @ti92PlotViewerSizeChanged;
  viewer.CloseRequestFcn = @ti92ClosePlotViewer;
  viewer.DeleteFcn = @ti92PlotViewerDeleted;
  ti92LayoutPlotViewer(viewer);
  ti92InstallSafeCallbacks(viewer);
end

function [name, tag] = ti92PlotViewerIdentity(kind)
  if strcmp(kind, 'graph')
    name = 'TI-92 Graph';
    tag = 'ti92GraphViewer';
  elseif strcmp(kind, 'surface')
    name = 'TI-92 3D Graph';
    tag = 'ti92SurfaceViewer';
  else
    name = 'TI-92 Data Plot';
    tag = 'ti92StatisticsViewer';
  end
end

function traceLabel = ti92CreateGraphControls(viewer)
  labels = {'-', '+', 'Reset', 'Box', '< Trace', 'Trace >', 'Next fn'};
  actions = {'out', 'in', 'reset', 'box', 'previous', 'next', 'function'};
  for k = 1:numel(labels)
    uicontrol(viewer, 'Style', 'pushbutton', 'String', labels{k}, ...
    'Tag', ['ti92GraphAction', num2str(k)], ...
    'Callback', @(src, event) ti92GraphWindowCommand(src, actions{k}));
  end
  uicontrol(viewer, 'Style', 'pushbutton', 'String', 'Save', ...
  'Tag', 'ti92PlotSave', 'Callback', @ti92SavePlotCallback);
  uicontrol(viewer, 'Style', 'pushbutton', 'String', 'CSV', ...
  'Tag', 'ti92PlotCsv', 'Callback', @ti92ExportGraphDataCallback);
  traceLabel = uicontrol(viewer, 'Style', 'text', 'String', 'TRACE unavailable', ...
  'Tag', 'ti92TraceLabel', 'HorizontalAlignment', 'left');
end

function ti92CreateSurfaceControls(viewer)
  labels = {'Left', 'Right', 'Up', 'Down', 'Home'};
  actions = {'left', 'right', 'up', 'down', 'home'};
  for k = 1:numel(labels)
    uicontrol(viewer, 'Style', 'pushbutton', 'String', labels{k}, ...
    'Tag', ['ti92SurfaceAction', num2str(k)], ...
    'Callback', @(src, event) ti92SurfaceViewCommand(src, actions{k}));
  end
  uicontrol(viewer, 'Style', 'pushbutton', 'String', 'Save image', ...
  'Tag', 'ti92PlotSave', 'Callback', @ti92SavePlotCallback);
end

function ti92CreateStatisticsControls(viewer)
  uicontrol(viewer, 'Style', 'pushbutton', 'String', 'Save image', ...
  'Tag', 'ti92PlotSave', 'Callback', @ti92SavePlotCallback);
end
%=============================================================================
