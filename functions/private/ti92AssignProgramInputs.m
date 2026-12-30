%=============================================================================
function names = ti92AssignProgramInputs(inputText)
  names = {};
  definitions = ti92SplitArguments(char(inputText), ';');
  for k = 1:numel(definitions)
    definition = strtrim(definitions{k});
    if isempty(definition)
      continue
    end
    equal = strfind(definition, '=');
    if isempty(equal)
      error('calculator:Ti:programInput', 'Expected name=value: %s', definition);
    end
    name = strtrim(definition(1:equal(1) - 1));
    expression = strtrim(definition(equal(1) + 1:end));
    if ~isvarname(name)
      error('calculator:Ti:programInputName', 'Invalid input name: %s', name);
    end
    value = evalin('base', expression);
    assignin('base', name, value);
    names{end + 1} = name;
  end
end
%=============================================================================
