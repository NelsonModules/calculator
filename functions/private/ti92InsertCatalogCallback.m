%=============================================================================
function ti92InsertCatalogCallback(source, event, target)
  if nargin < 3
    target = 'home';
  end
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  value = state.controls.catalog.Value;
  if strcmp(value, '(no match)')
    return
  end
  if strcmpi(target, 'program')
    program = ti92TextAreaText(state.controls.programInput.Value);
    if isempty(strtrim(program))
      program = value;
    else
      program = [program, sprintf('\n'), value];
    end
    state.controls.programInput.Value = ti92SplitLines(program);
    state = ti92ShowApplication(state, state.controls.programTab, 'PRG');
  else
    state.controls.input.Value = [state.controls.input.Value, value];
    state = ti92HideApplications(state);
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
  end
  fig . UserData = state;
end
%=============================================================================
