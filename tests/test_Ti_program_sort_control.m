% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
sorted = calculator.Sort('ascend', [2 1 4 3], [4 3 2 1]);
assert_isequal(sorted{1}, [1 2 3 4]);
assert_isequal(sorted{2}, [3 4 1 2]);
sorted = calculator.Sort('descend', [2; 1; 4; 3], [1; 2; 3; 4]);
assert_isequal(sorted{1}, [4; 3; 2; 1]);
assert_isequal(sorted{2}, [3; 4; 1; 2]);
assert_checkerror("calculator.Sort('ascend',[1 2],[1 2 3])", ...
  'Sort arguments must be vectors with equal dimensions.');
%=============================================================================
source = ['{2,1,4,3} -> first', newline, ...
  '{4,3,2,1} -> second', newline, ...
  '{20,10,40,30} -> third', newline, ...
  'SortA first,second,third'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'first'), [1 2 3 4]);
assert_isequal(evalin('base', 'second'), [3 4 1 2]);
assert_isequal(evalin('base', 'third'), [10 20 30 40]);
assert_istrue(contains(translated, 'calculator.Sort(''ascend'''));
source = ['{2,1,4,3} -> first', newline, ...
  '{1,2,3,4} -> second', newline, 'SortD first,second'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'first'), [4 3 2 1]);
assert_isequal(evalin('base', 'second'), [3 4 1 2]);
%=============================================================================
source = ['{2,1} -> first', newline, '{1,2,3} -> second', newline, ...
  'SortA first,second'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'equal dimensions'));
assert_isequal(evalin('base', 'first'), [2 1]);
assert_isequal(evalin('base', 'second'), [1 2 3]);
%=============================================================================
exitProgram = ['0 -> total', newline, 'For i,1,5,1', newline, ...
  'If i=3 Then', newline, 'Exit', newline, 'EndIf', newline, ...
  'total+i -> total', newline, 'EndFor'];
[ok, text] = ti92ExecuteProgram(exitProgram, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'total'), 3);
cycleProgram = ['0 -> total', newline, 'For i,1,5,1', newline, ...
  'If i=3 Then', newline, 'Cycle', newline, 'EndIf', newline, ...
  'total+i -> total', newline, 'EndFor'];
[ok, text] = ti92ExecuteProgram(cycleProgram, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'total'), 12);
%=============================================================================
seedProgram = ['RandSeed 1147', newline, 'rand() -> firstRandom', newline, ...
  'RandSeed 1147', newline, 'rand() -> secondRandom'];
[ok, text, translated] = ti92ExecuteProgram(seedProgram, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'firstRandom'), ...
  evalin('base', 'secondRandom'));
assert_istrue(contains(translated, 'rng(1147)'));
%=============================================================================
assert_isequal(ti92NativeCatalogDescription('SortA list1,list2'), ...
  'Sort vectors together using the order of the first vector.');
fig = Ti('Visible', 'off');
state = fig.UserData;
expectedItems = {'SortA list1,list2', 'SortD list1,list2', ...
  'RandSeed number', 'Exit', 'Cycle'};
assert_istrue(all(ismember(expectedItems, state.catalogAllItems)));
feval(fig.CloseRequestFcn, fig, []);
evalin('base', ...
  'clear(''first'',''second'',''third'',''total'',''i'',''firstRandom'',''secondRandom'')');
%=============================================================================
