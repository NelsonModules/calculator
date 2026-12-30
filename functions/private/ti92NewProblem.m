%=============================================================================
function [state, clearedCount] = ti92NewProblem(state)
  state = ti92EnsureStatisticsState(state);
  info = ti92WorkspaceVariableInfo();
  state = ti92SyncVariableLinks(state, info);
  clearedCount = 0;
  for k = 1:numel(info)
    name = char(info(k).name);
    if ~ti92IsSingleLetterName(name)
      continue
    end
    index = find(strcmp({state.varLinkEntries.name}, name), 1);
    if isempty(index) || ...
        ~strcmp(state.varLinkEntries(index).folder, state.currentFolder)
      continue
    end
    [allowed, unused] = ti92VariableChangeAllowed(state, name);
    if allowed
      evalin('base', ['clear(''', name, ''')']);
      clearedCount = clearedCount + 1;
    end
  end
  data = state.controls.graphFunctionTable.Data;
  for k = 1:size(data, 1)
    data{k, 1} = false;
  end
  state.controls.graphFunctionTable.Data = data;
  state.controls.graphRowEnabled.Value = false;
  state.tableData = [];
  state.controls.tableOutput.Data = zeros(0, 2);
  state.controls.tableOutput.ColumnName = {'x', 'y'};
  state.controls.tableMessage.Text = 'Table cleared.';
  state.graphTraceX = {};
  state.graphTraceY = {};
  state.graphSampleData = [];
  state.graphDrawObjects = ti92EmptyGraphDrawings();
  for k = 1:numel(state.statPlots)
    state.statPlots(k).enabled = false;
  end
  state.controls.programOutput.Value = {''};
  state = ti92ClearHomeState(state);
  assignin('base', 'errornum', 0);
  calculator.IO('reset');
  state = ti92ClosePlotPair(state, 'graph');
  state = ti92ClosePlotPair(state, 'surface');
  state = ti92RefreshVariableControls(state, '', ...
  [num2str(clearedCount), ' single-letter variable(s) cleared.']);
end

function result = ti92IsSingleLetterName(name)
  result = length(name) == 1 && ...
  lower(name) >= 'a' && lower(name) <= 'z';
end
%=============================================================================
