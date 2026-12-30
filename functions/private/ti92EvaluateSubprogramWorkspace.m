%=============================================================================
function [result, changedNames, changedValues] = ti92EvaluateSubprogramWorkspace( ...
    ti92__source, ti92__parameterNames, ti92__parameterValues, ti92__kind, ...
    ti92__globalNames, ti92__globalValues)
  ti92__localNames = ti92BasicLocalNames(ti92__source);
  ti92__excluded = [ti92__parameterNames ti92__localNames];
  ti92__prelude = {};
  changedNames = {};
  for ti92__index = 1:numel(ti92__globalNames)
    ti92__name = char(ti92__globalNames{ti92__index});
    if ~isvarname(ti92__name) || startsWith(ti92__name, 'ti92__') || ...
        any(strcmpi(ti92__excluded, ti92__name))
      continue
    end
    ti92__prelude{end + 1} = [ti92__name, ' = ti92__globalValues{', ...
    num2str(ti92__index), '};'];
    changedNames{end + 1} = ti92__name;
  end
  for ti92__index = 1:numel(ti92__parameterNames)
    ti92__name = ti92__parameterNames{ti92__index};
    ti92__prelude{end + 1} = [ti92__name, ' = ti92__parameterValues{', ...
    num2str(ti92__index), '};'];
  end
  ti92__entry = ti92SubprogramEntryLabel(ti92__source);
  ti92__translated = ti92TranslateTiBasic( ...
  ['Lbl ', ti92__entry, sprintf('\n'), char(ti92__source)]);
  ti92__postlude = ti92SubprogramPostlude(changedNames, ti92__kind);
  ti92__script = strjoin( ...
  [ti92__prelude {ti92__translated} ti92__postlude], sprintf('\n'));
  result = [];
  changedValues = cell(size(changedNames));
  eval(ti92__script);
end

function lines = ti92SubprogramPostlude(names, kind)
  lines = {'if ti92__programHasResult', ...
  'result = ti92__programResult;', ...
  ['elseif strcmpi(char(ti92__kind), ''func'')', sprintf('\n'), ...
  'error(''calculator:Ti:functionReturn'', ', ...
  '''An internal Func must execute Return with a value.'');'], 'end'};
  for k = 1:numel(names)
    lines{end + 1} = ['changedValues{', num2str(k), '} = ', names{k}, ';'];
  end
end
%=============================================================================
