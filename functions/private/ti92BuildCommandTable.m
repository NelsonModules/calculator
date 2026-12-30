%=============================================================================
function [state, values, text] = ti92BuildCommandTable(state, arguments)
  mode = state.graphMode;
  if ~any(strcmp(mode, {'Function', 'Parametric', 'Polar'}))
    error('calculator:Ti:tableMode', 'Table supports Function, Parametric, and Polar graph modes.');
  end
  state = ti92SetTableCommandExpressions(state, mode, arguments);
  range = [state.controls.tableStart.Value, state.controls.tableEnd.Value, ...
    state.controls.tableStep.Value];
  state.tableGraphMode = '';
  state = ti92ConfigureTableForGraphMode(state);
  state.controls.tableStart.Value = range(1);
  state.controls.tableEnd.Value = range(2);
  state.controls.tableStep.Value = range(3);
  [state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
  if ~ok
    error('calculator:Ti:tableGeneration', text);
  end
  state.tableData = values;
  state.controls.tableOutput.Data = values;
  state.controls.tableOutput.ColumnName = columns;
  state.controls.tableOutput.ColumnSortable = true(1, numel(columns));
  state.controls.tableMessage.Text = text;
  state = ti92ShowApplication(state, state.controls.tableTab, 'TABLE');
end

function state = ti92SetTableCommandExpressions(state, mode, arguments)
  if strcmp(mode, 'Function')
    ti92RequireTableExpressionCount(arguments, 1, 2, mode);
    expression = ti92RewriteTableVariable(arguments{1}, ...
    ti92OptionalTableVariable(arguments, 2, 'x'), 'x');
    state.controls.graphExpression.Value = expression;
    state.controls.graphFunctionTable.Data = ti92GraphFunctionsFromExpression( ...
    expression, state.controls.graphFunctionTable.Data, state.controls.graphStyle.Value);
    state.graphQuickSnapshot = expression;
  elseif strcmp(mode, 'Parametric')
    ti92RequireTableExpressionCount(arguments, 2, 3, mode);
    variable = ti92OptionalTableVariable(arguments, 3, 't');
    state.controls.advancedExpression1.Value = ...
    ti92RewriteTableVariable(arguments{1}, variable, 't');
    state.controls.advancedExpression2.Value = ...
    ti92RewriteTableVariable(arguments{2}, variable, 't');
    state = ti92ApplyAdvancedGraphMode(state, 'Parametric', false);
  else
    ti92RequireTableExpressionCount(arguments, 1, 2, mode);
    variable = ti92OptionalTableVariable(arguments, 2, 'q');
    state.controls.advancedExpression1.Value = ...
    ti92RewriteTableVariable(arguments{1}, variable, 't');
    state = ti92ApplyAdvancedGraphMode(state, 'Polar', false);
  end
end

function ti92RequireTableExpressionCount(arguments, minimum, maximum, mode)
  if numel(arguments) < minimum || numel(arguments) > maximum
    error('calculator:Ti:tableArgumentsSTableExpectsS', '%s Table expects %s to %s argument(s).', mode, num2str(minimum), num2str(maximum));
  end
  for k = 1:numel(arguments)
    if isempty(strtrim(char(arguments{k})))
      error('calculator:Ti:tableArgumentsTableArgumentsCannotEmpty', 'Table arguments cannot be empty.');
    end
  end
end

function variable = ti92OptionalTableVariable(arguments, index, fallback)
  variable = fallback;
  if numel(arguments) >= index
    variable = ti92GraphDrawingTextArgument(arguments{index});
  end
  if isempty(regexp(variable, '^[A-Za-z][A-Za-z0-9_]*$', 'once'))
    error('calculator:Ti:tableVariable', 'Table variable name is invalid.');
  end
end

function expression = ti92RewriteTableVariable(expression, variable, target)
  expression = strtrim(char(expression));
  if ~strcmp(variable, target)
    expression = regexprep(expression, ['\<', variable, '\>'], target);
  end
end
%=============================================================================
