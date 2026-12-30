% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
evalin('base', 'clear(''ti92_modes'')');
[command, arguments] = ti92ParseSystemCommand('setMode("Angle","Degree")');
assert_isequal(command, 'setmode');
assert_isequal(arguments, {'"Angle"', '"Degree"'});
[command, unused] = ti92ParseSystemCommand('getConfg()');
assert_isequal(command, 'getconfg');
[command, unused] = ti92ParseSystemCommand('switchValue + 1');
assert_istrue(isempty(command));
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, configuration] = ...
ti92SystemCommand(state, 'getConfg()');
assert_istrue(handled && ok, text);
assert_istrue(iscell(configuration));
assert_isequal(configuration{strcmp(configuration(:, 1), 'Version'), 2}, '1.0.0');
assert_isequal(configuration{strcmp(configuration(:, 1), 'Screen Width'), 2}, 240);
assert_isequal(configuration{strcmp(configuration(:, 1), 'Screen Height'), 2}, 120);

[unused, state, ok, text, value] = ...
ti92SystemCommand(state, 'getMode("Angle")');
assert_istrue(ok, text);
assert_isequal(value, 'RADIAN');
[unused, state, ok, text, previous] = ...
ti92SystemCommand(state, 'setMode("Angle","Degree")');
assert_istrue(ok, text);
assert_isequal(previous, 'RADIAN');
assert_isequal(state.angleMode, 'DEG');
assert_isequal(state.controls.modeAngleMode.Value, 'DEG');
assert_isequal(state.controls.toolsAngleMode.Value, 'DEG');

[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode("Display Digits","Fix 2")');
assert_istrue(ok, text);
assert_isequal(state.displayFormat, 'Fix');
assert_isequal(state.displayDigits, 2);
[ok, formatted] = ti92EvaluateExpression('pi', state.resultMode, ...
  state.displayDigits, state.numberFormat, state.complexFormat, ...
  state.angleMode, state.vectorFormat, state.varLinkEntries, state.displayFormat);
assert_istrue(ok, formatted);
assert_isequal(formatted, '3.14');

[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode({"Exponential Format","Scientific", ...
  "Complex Format","Polar","Vector Format","Cylindrical", ...
  "Pretty Print","Off","Exact/Approx","Approximate","Base","Hex"})');
assert_istrue(ok, text);
assert_isequal(state.numberFormat, 'Scientific');
assert_isequal(state.complexFormat, 'Polar');
assert_isequal(state.vectorFormat, 'Cylindrical');
assert_isfalse(state.prettyPrint);
assert_isequal(state.resultMode, 'APPROX');
assert_isequal(state.baseMode, 'Hex');
assert_isequal(state.controls.modeBaseMode.Value, 'Hex');

[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode("Graph","Parametric")');
assert_istrue(ok, text);
assert_isequal(state.graphMode, 'Parametric');
assert_isequal(state.controls.modeGraphMode.Value, 'Parametric');
assert_isequal(state.controls.advancedGraphMode.Value, 'Parametric');
[unused, state, ok, text, allModes] = ...
ti92SystemCommand(state, 'getMode("ALL")');
assert_istrue(ok, text);
assert_isequal(size(allModes), [15 2]);
assignin('base', 'ti92_modes', allModes);
[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode("Angle","Gradian")');
assert_istrue(ok, text);
[unused, state, ok, text, restoredModes] = ...
ti92SystemCommand(state, 'setMode(ti92_modes)');
assert_istrue(ok, text);
assert_isequal(size(restoredModes), [15 2]);
assert_isequal(state.angleMode, 'DEG');

[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode({"Split 1 App","Home", ...
  "Split 2 App","Table","Split Screen Ratio","1:2", ...
  "Split Screen","Left-Right"})');
assert_istrue(ok, text);
assert_istrue(state.splitOpen);
assert_isequal(state.splitMode, 'LEFT-RIGHT');
assert_isequal(state.splitRatio, '1:2');
assert_isequal(state.splitApp2, 'Table');
[unused, state, ok, text, previous] = ti92SystemCommand(state, 'switch()');
assert_istrue(ok, text);
assert_isequal(previous, 1);
assert_isequal(state.splitActivePane, 2);
[unused, state, ok, text, previous] = ti92SystemCommand(state, 'switch(1)');
assert_istrue(ok, text);
assert_isequal(previous, 2);
assert_isequal(state.splitActivePane, 1);
[unused, state, ok, text, previous] = ti92SystemCommand(state, 'switch(0)');
assert_istrue(ok, text);
assert_isequal(previous, 1);
assert_isequal(state.splitActivePane, 1);
[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setMode("Split Screen","Full")');
assert_istrue(ok, text);
assert_isfalse(state.splitOpen);

[unused, state, ok, text, units] = ti92SystemCommand(state, 'getUnits()');
assert_istrue(ok, text);
assert_isequal(units{1}, 'SI');
[unused, state, ok, text, previousUnits] = ...
ti92SystemCommand(state, 'setUnits({"ENG/US"})');
assert_istrue(ok, text);
assert_isequal(previousUnits{1}, 'SI');
assert_isequal(state.unitSystem, 'ENG/US');
assert_isequal(state.unitDefaults{strcmp(state.unitDefaults(:, 1), 'Length'), 2}, 'ft');
[unused, state, ok, text, unused] = ...
ti92SystemCommand(state, 'setUnits({"CUSTOM","Length","_cm","Mass","_g"})');
assert_istrue(ok, text);
assert_isequal(state.unitSystem, 'CUSTOM');
assert_isequal(state.unitDefaults{strcmp(state.unitDefaults(:, 1), 'Length'), 2}, 'cm');
assert_isequal(state.unitDefaults{strcmp(state.unitDefaults(:, 1), 'Mass'), 2}, 'g');
assert_istrue(contains(state.controls.unitTitle.Text, 'CUSTOM'));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.settings.displayFormat, 'Fix');
assert_isequal(session.settings.graphMode2, 'Function');
assert_isequal(session.settings.numberOfGraphs, 1);
assert_isfalse(session.settings.prettyPrint);
assert_isequal(session.settings.baseMode, 'Hex');
assert_isequal(session.apps.units.system, 'CUSTOM');
state.displayFormat = 'Float';
state.unitSystem = 'SI';
state = ti92ApplySession(state, session);
assert_isequal(state.displayFormat, 'Fix');
assert_isequal(state.unitSystem, 'CUSTOM');

legacy = session;
legacy.settings = rmfield(legacy.settings, ...
  {'displayFormat', 'graphMode2', 'numberOfGraphs', 'prettyPrint', 'baseMode'});
legacy.apps.units = rmfield(legacy.apps.units, {'system', 'defaults'});
state = ti92ApplySession(state, legacy);
assert_isequal(state.displayFormat, 'Float');
assert_isequal(state.graphMode2, 'Function');
assert_isequal(state.numberOfGraphs, 1);
assert_istrue(state.prettyPrint);
assert_isequal(state.baseMode, 'Dec');
assert_isequal(state.unitSystem, 'SI');

state.controls.input.Value = 'getMode("Angle")';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 'DEGREE');
assert_istrue(contains(state.history{end}, 'DEGREE'));
close(fig);
evalin('base', 'clear(''ti92_modes'')');
%=============================================================================
