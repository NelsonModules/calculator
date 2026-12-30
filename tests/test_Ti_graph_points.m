% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
assignin('base', 'pointRows', [10 20]);
assignin('base', 'pointColumns', [30 40]);
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PxlOn pointRows,pointColumns');
assert_istrue(ok);
[unused, state, ok, text, value] = ...
ti92GraphDrawingCommand(state, 'pxlTest(pointRows,pointColumns)');
assert_istrue(ok);
assert_isequal(value, [true true]);
assert_isequal(text, '[true true]');

[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PxlChg pointRows,pointColumns');
assert_istrue(ok);
[unused, state, ok, unused, value] = ...
ti92GraphDrawingCommand(state, 'pxlTest(pointRows,pointColumns)');
assert_istrue(ok);
assert_isequal(value, [false false]);

assignin('base', 'pointX', [-1 1]);
assignin('base', 'pointY', [0 0]);
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PtOn pointX,pointY');
assert_istrue(ok);
[unused, state, ok, unused, value] = ...
ti92GraphDrawingCommand(state, 'ptTest(pointX,pointY)');
assert_istrue(ok);
assert_isequal(value, [true true]);
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PtOff pointX,pointY');
assert_istrue(ok);
[unused, state, ok, unused, value] = ...
ti92GraphDrawingCommand(state, 'ptTest(pointX,pointY)');
assert_istrue(ok);
assert_isequal(value, [false false]);
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PtChg pointX,pointY');
assert_istrue(ok);

[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'pxlTest(10.5,20)');
assert_istrue(~ok);
assert_istrue(contains(text, 'must be integers'));
[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'pxlTest(103,20)');
assert_istrue(~ok);
assert_istrue(contains(text, 'row 0..102'));
assignin('base', 'columnPoints', [10; 20]);
[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'pxlTest(pointRows,columnPoints)');
assert_istrue(~ok);
assert_istrue(contains(text, 'equally sized'));

commands = {'PtChg 2,4', 'PtOff 2,4', 'PtOn 3,5', 'ptTest(3,5)', ...
  'PtText "sample",3,5', 'PxlChg 2,4', 'PxlCrcl 50,125,40,1', ...
  'PxlHorz 25,1', 'PxlLine 80,20,30,150,1', 'PxlOff 25,50', ...
  'PxlOn 25,50', 'pxlTest(25,50)', 'PxlText "sample",20,50', ...
  'PxlVert 50,1'};
for k = 1:numel(commands)
  assert_istrue(any(strcmp(state.catalogAllItems, commands{k})));
  description = ti92CatalogDescription(commands{k});
  assert_istrue(~startsWith(description, 'Insert '));
end

evalin('base', ...
  'clear(''pointRows'', ''pointColumns'', ''pointX'', ''pointY'', ''columnPoints'')');
feval(fig.CloseRequestFcn, fig, []);
%=============================================================================
