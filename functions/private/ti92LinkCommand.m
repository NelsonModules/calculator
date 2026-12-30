%=============================================================================
function [handled, state, ok, text, value] = ti92LinkCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseLinkCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    if numel(arguments) ~= 1
      error('calculator:Ti:linkArguments', '%s expects one variable name.', command);
    end
    name = ti92LinkCommandVariable(arguments{1});
    if strcmp(command, 'getcalc')
      [state, value] = ti92GetCalcValue(state, name);
      text = ti92FormatValue(value);
    else
      [package, state] = ti92CreateLinkPackage(state, {name}, false);
      ti92WriteLinkFile(ti92LinkPortFile(), package);
      value = evalin('base', name);
      text = 'Done';
    end
    state = ti92RefreshLinkControls(state, [upper(command), ': ', name, '.']);
    ok = true;
  catch e
    text = e.message;
  end
end

function name = ti92LinkCommandVariable(argument)
  name = strtrim(char(argument));
  if length(name) >= 2 && ...
      ((name(1) == '"' && name(end) == '"') || ...
      (name(1) == '''' && name(end) == ''''))
    name = name(2:end - 1);
  end
  if ~isvarname(name)
    error('calculator:Ti:linkVariableInvalidLinkVariableName', 'Invalid link variable name.');
  end
end

function [state, value] = ti92GetCalcValue(state, targetName)
  filename = ti92LinkPortFile();
  if ~isfile(filename)
    error('calculator:Ti:linkEmpty', 'No link data is waiting.');
  end
  package = ti92ReadLinkFile(filename);
  if ~strcmp(package.kind, 'selection') || numel(package.variables) ~= 1
    error('calculator:Ti:linkPort', 'Link port requires one variable.');
  end
  package.variables(1).name = targetName;
  [state, report] = ti92ApplyLinkPackage(state, package, 'Overwrite', false);
  if report.imported ~= 1
    error('calculator:Ti:linkProtected', report.messages{1});
  end
  delete(filename);
  value = evalin('base', targetName);
end
%=============================================================================
