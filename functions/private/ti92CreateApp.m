%=============================================================================
function fig = ti92CreateApp(opts)
  state = ti92DefaultState();
  designSize = [1050 700];
  requestedVisibility = opts.Visible;
  opts.Position = ti92FitPositionToScreen(opts.Position, designSize);

  fig = uifigure('Name', 'TI-92 Nelson', ...
  'Visible', 'off', 'Position', opts.Position, ...
  'Resize', 'on', 'Color', [0.20 0.27 0.29], 'Tag', 'ti92App');
  fig . HandleVisibility = 'on';
  if isprop(fig, 'AutoResizeChildren')
    fig . AutoResizeChildren = 'off';
  end
  root = uipanel(fig, 'Title', '', 'BorderType', 'none', ...
  'AutoResizeChildren', 'off', 'BackgroundColor', [0.20 0.27 0.29], ...
  'Position', [0 0 designSize]);
  state.controls.root = root;
  uilabel(root, 'Text', '', 'BackgroundColor', [0.04 0.06 0.06], ...
  'Position', [8 36 1034 628]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.04 0.06 0.06], ...
  'Position', [30 16 990 668]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.38 0.43 0.43], ...
  'Position', [18 48 1014 604]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.38 0.43 0.43], ...
  'Position', [42 30 966 640]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.20 0.27 0.29], ...
  'Position', [30 60 990 580]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.20 0.27 0.29], ...
  'Position', [54 44 942 612]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.11 0.16 0.17], ...
  'Position', [28 630 994 34]);
  uilabel(root, 'Text', '', 'BackgroundColor', [0.09 0.13 0.14], ...
  'Position', [92 382 536 234]);

  uilabel(root, 'Text', 'NELSON INSTRUMENTS', ...
  'FontColor', [0.92 0.92 0.86], 'FontWeight', 'bold', ...
  'FontSize', 10, 'BackgroundColor', [0.11 0.16 0.17], ...
  'Position', [108 636 220 20]);
  uilabel(root, 'Text', 'voyage n92', ...
  'FontColor', [0.92 0.92 0.86], 'FontWeight', 'bold', ...
  'HorizontalAlignment', 'right', 'BackgroundColor', [0.09 0.14 0.16], ...
  'FontSize', 10, 'Position', [488 636 128 20]);
  uilabel(root, 'Text', 'TI  92', 'FontColor', [0.92 0.92 0.86], ...
  'FontSize', 9, 'FontWeight', 'bold', 'HorizontalAlignment', 'right', ...
  'BackgroundColor', [0.11 0.16 0.17], 'Position', [922 636 64 20]);

  screen = uipanel(root, 'Title', '', 'BorderType', 'line', ...
  'BorderColor', [0.01 0.01 0.01], 'BorderWidth', 3, ...
  'BackgroundColor', [0.48 0.56 0.42], 'Position', [108 398 504 202]);
  state.controls.lcdScreen = screen;
  state = ti92BuildLcdHome(screen, state);
  state.controls.status = uilabel(screen, 'Text', 'RAD  AUTO  MAIN', ...
  'FontName', 'Consolas', 'FontSize', 12, 'FontWeight', 'bold', ...
  'BackgroundColor', [0.58 0.66 0.51], 'Position', [10 166 478 20]);
  state.controls.input = uieditfield(screen, 'Value', 'sin(pi / 4)^2', ...
  'FontName', 'Consolas', 'FontSize', 12, ...
  'BackgroundColor', [0.67 0.75 0.58], ...
  'Position', [10 10 478 30], 'Tag', 'ti92Input');
  state.controls.history = uilabel(screen, ...
  'Text', ti92HistoryText(state.history), 'FontName', 'Consolas', ...
  'FontSize', 9, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
  'WordWrap', 'on', 'BackgroundColor', [0.72 0.80 0.64], ...
  'Position', [10 42 478 22], ...
  'Tag', 'ti92History');
  state = ti92SetLcdMode(state, 'home');

  state = ti92BuildFunctionKeys(root, state);
  state = ti92BuildKeyboard(root, state);
  state = ti92BuildNumericPad(root, state);

  tabs = uitabgroup(root, 'Position', [1300 82 370 526], ...
  'Visible', 'off', 'TabLocation', 'top');
  state.controls.tabs = tabs;
  state = ti92BuildHomeTab(state, tabs);
  state = ti92BuildModeTab(state, tabs);
  state = ti92BuildGraphTab(state, tabs);
  state = ti92BuildTwoGraphTab(state, tabs);
  state = ti92BuildGraphDrawingTab(state, tabs);
  state = ti92BuildGraphPictureTab(state, tabs);
  state = ti92BuildSurfaceTab(state, tabs);
  state = ti92BuildAdvancedGraphTab(state, tabs);
  state = ti92BuildAlgebraTab(state, tabs);
  state = ti92BuildCalculusTab(state, tabs);
  state = ti92BuildMatrixTab(state, tabs);
  state = ti92BuildListTab(state, tabs);
  state = ti92BuildVectorTab(state, tabs);
  state = ti92BuildPolynomialTab(state, tabs);
  state = ti92BuildConicsTab(state, tabs);
  state = ti92BuildSequenceTab(state, tabs);
  state = ti92BuildTransformTab(state, tabs);
  state = ti92BuildOdeAnalysisTab(state, tabs);
  state = ti92BuildProgramTab(state, tabs);
  state = ti92BuildCatalogTab(state, tabs);
  state = ti92BuildTableTab(state, tabs);
  state = ti92BuildStatisticsTab(state, tabs);
  state = ti92BuildDataTab(state, tabs);
  state = ti92BuildSolverTab(state, tabs);
  state = ti92BuildBasesTab(state, tabs);
  state = ti92BuildUnitsTab(state, tabs);
  state = ti92BuildMemoryTab(state, tabs);
  state = ti92BuildVariablesTab(state, tabs);
  state = ti92BuildGeometryTab(state, tabs);
  state = ti92BuildNumberTheoryTab(state, tabs);
  state = ti92BuildFinanceTab(state, tabs);
  state = ti92BuildCashFlowTab(state, tabs);
  state = ti92BuildProbabilityTab(state, tabs);
  state = ti92BuildTextTab(state, tabs);
  state = ti92BuildCustomMenuTab(state, tabs);
  state = ti92BuildLinkTab(state, tabs);
  state = ti92BuildToolsTab(state, tabs);
  state = ti92ConfigureApplicationTabs(state);
  state = ti92BuildCustomMenuPopup(root, state);
  state = ti92BuildSplitScreenUi(fig, state);
  state = ti92ApplyDisplayContrast(state, state.displayContrast);

  state.layout = struct();
  state.layout.DesignSize = designSize;
  state.layout.RenderScaleFactor = ti92UiRenderScaleFactor();
  state.layout.WindowScale = 1;
  state.layout.LastLogicalWindowSize = fig.Position(3:4);
  state.layout.WindowReportsScaled = false;
  state.layout.ResizeTimer = [];
  state.layout.WindowStateTimer = [];
  state.layout.ResizeBusy = false;
  state.layout.WindowLayout = ti92CaptureWindowLayout(fig, ...
    [state.controls.splitPanel1 state.controls.splitPanel2], state.controls.tabs);
  state.layout.PageLayouts = ti92CapturePageLayouts(state.controls.tabs);
  state = ti92ApplyWindowScale(state, min(fig.Position(3:4) ./ designSize));
  fig . UserData = state;
  fig . WindowKeyPressFcn = @ti92PhysicalKeyPressed;
  fig . SizeChangedFcn = @ti92WindowSizeChanged;
  fig . CloseRequestFcn = @ti92CloseApp;
  fig . DeleteFcn = @ti92DeleteApp;
  ti92InstallSafeCallbacks(fig);
  if strcmp(requestedVisibility, 'on')
    fig . WindowState = 'normal';
    fig . Visible = 'on';
    drawnow();
    if any(abs(fig.Position - opts.Position) > 0.5)
      fig . Position = opts.Position;
    end
    state = fig.UserData;
    state.layout.LastReportedWindowPosition = fig.Position;
    state.layout.WindowStateTimer = ti92CreateWindowStateMonitor(fig);
    fig.UserData = state;
  end
end
%=============================================================================
