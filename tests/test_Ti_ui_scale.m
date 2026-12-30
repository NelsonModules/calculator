% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

factor = ti92UiRenderScaleFactor();
assert_istrue(isfinite(factor));
assert_istrue(factor >= 1 && factor <= 4);
fig = Ti('Visible', 'off', 'Position', [80 80 630 420]);
state = fig.UserData;
assert_isapprox(state.layout.RenderScaleFactor, factor, 1e-12);
assert_isapprox(state.layout.LogicalWindowScale, 0.6, 1e-12);
assert_isapprox(state.layout.WindowScale, 0.6, 1e-12);
assert_isapprox(state.controls.root.Position, ...
  [0 0 630 420] .* [1 1 factor factor], 1e-9);
assert_isapprox(state.controls.input.FontSize, max(6, 12 * 0.6), 1e-9);

fig.Position = [80 80 840 560];
feval(fig.SizeChangedFcn, fig, []);
feval(fig.SizeChangedFcn, fig, []);
pause(0.08);
drawnow();
state = fig.UserData;
assert_isapprox(state.controls.root.Position, ...
  [0 0 840 560] .* [1 1 factor factor], 1e-9);
assert_isapprox(state.controls.input.FontSize, max(6, 12 * 0.8), 1e-9);
assert_istrue(isempty(state.layout.ResizeTimer));
close(fig);

fig = Ti('Visible', 'on', 'Position', [80 80 630 420]);
state = fig.UserData;
state = ti92ShowApplication(state, state.controls.graphDrawTab, 'DRAW');
fig.UserData = state;
drawnow();
pause(0.08);
drawnow();
state = fig.UserData;
assert_isapprox(state.layout.LogicalWindowScale, 0.6, 1e-9);
assert_isapprox(state.layout.WindowScale, 0.6, 1e-9);
assert_isapprox(state.controls.root.Position, ...
  [0 0 630 420] .* [1 1 factor factor], 1e-9);
assert_isapprox(state.controls.tabs.Position, ...
  [630 82 370 526] .* 0.6, 1e-9);
close(fig);
%=============================================================================
