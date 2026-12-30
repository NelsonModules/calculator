%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_istrue(state.controls.graphGrid.Value);
assert_istrue(state.controls.graphAxesVisible.Value);
assert_isfalse(state.controls.graphEqual.Value);

plotFigure = figure('Visible', 'off');
ax = axes(plotFigure);
plot(ax, [0 1], [0 2]);
state.controls.graphGrid.Value = false;
state.controls.graphAxesVisible.Value = false;
state.controls.graphEqual.Value = true;
ti92ApplyGraphFormat(ax, state, false);
assert_isequal(char(ax.XGrid), 'off');
assert_isequal(char(ax.YGrid), 'off');
assert_isequal(char(ax.Visible), 'off');
assert_isequal(ax.DataAspectRatio, [1 1 1]);

state.controls.graphGrid.Value = true;
state.controls.graphAxesVisible.Value = true;
state.controls.graphEqual.Value = false;
ti92ApplyGraphFormat(ax, state, false);
assert_isequal(char(ax.XGrid), 'on');
assert_isequal(char(ax.YGrid), 'on');
assert_isequal(char(ax.Visible), 'on');
assert_isequal(ax.DataAspectRatioMode, 'auto');
close(plotFigure);

fig.UserData = state;
ti92GraphFormatChanged(state.controls.graphGrid, []);
state = fig.UserData;
assert_istrue(contains(state.controls.status.Text, 'FORMAT'));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_istrue(session.graph.grid);
assert_istrue(session.graph.axesVisible);
assert_isfalse(session.graph.equalAspect);

legacy = session;
legacy.graph = rmfield(legacy.graph, {'grid', 'axesVisible', 'equalAspect'});
state.controls.graphGrid.Value = false;
state.controls.graphAxesVisible.Value = false;
state.controls.graphEqual.Value = true;
state = ti92ApplySession(state, legacy);
assert_istrue(state.controls.graphGrid.Value);
assert_istrue(state.controls.graphAxesVisible.Value);
assert_isfalse(state.controls.graphEqual.Value);
close(fig);
%=============================================================================
