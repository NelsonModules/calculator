%=============================================================================
function [state, ok, text, values, columns] = ti92GenerateGraphModeTable(state)
  values = [];
  columns = {};
  mode = state.graphMode;
  try
    [first, last, step, parameter] = ti92TableRange(state);
    if strcmp(mode, 'Function')
      [state, expressions, labels] = ti92PrepareGraphSeries(state);
      parameter = first:step:last;
      values = parameter(:);
      for k = 1:numel(expressions)
        sample = ti92GraphSampleValues(expressions{k}, parameter);
        values(:, end + 1) = sample(:);
      end
      columns = [{'x'}, labels];
    elseif strcmp(mode, 'Parametric')
      t = parameter;
      x = ti92TableVector(state.controls.advancedExpression1.Value, 't', t);
      y = ti92TableVector(state.controls.advancedExpression2.Value, 't', t);
      values = [t(:), x(:), y(:)];
      columns = {'t', 'x', 'y'};
    elseif strcmp(mode, 'Polar')
      t = parameter;
      r = ti92TableVector(state.controls.advancedExpression1.Value, 't', t);
      x = r .* cos(t);
      y = r .* sin(t);
      values = [t(:), r(:), x(:), y(:)];
      columns = {'t', 'r', 'x', 'y'};
    elseif strcmp(mode, 'Sequence')
      [resultOk, message, n, y] = ti92SequenceData( ...
      state.controls.sequenceExpression.Value, state.controls.sequenceInitial.Value, ...
      round(first), round(last));
      ti92RequireTableResult(resultOk, message);
      values = [n(:), y(:)];
      columns = {'n', 'u(n)'};
    elseif strcmp(mode, 'Differential Eq.')
      [resultOk, message, t, y] = ti92OdeData( ...
      state.controls.advancedExpression1.Value, state.controls.advancedExpression2.Value, ...
      first, last, state.controls.advancedOdeMethod.Value, ...
      state.controls.advancedOdeSteps.Value);
      ti92RequireTableResult(resultOk, message);
      values = [t(:), y];
      columns = ti92OdeTableColumns(size(y, 2));
    else
      axisValues = parameter;
      [x, y] = meshgrid(axisValues, axisValues);
      z = ti92TableSurface(state.controls.surfaceExpression.Value, x, y);
      values = [x(:), y(:), z(:)];
      columns = {'x', 'y', 'z'};
    end
    if size(values, 1) > 500
      error('calculator:Ti:tableTooLarge', 'Table is limited to 500 rows.');
    end
    state.tableGraphMode = mode;
    text = [num2str(size(values, 1)), ' ', mode, ' rows generated.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [first, last, step, values] = ti92TableRange(state)
  controls = state.controls;
  first = controls.tableStart.Value;
  last = controls.tableEnd.Value;
  step = controls.tableStep.Value;
  if state.tableGraphLink && strcmp(controls.tableMode.Value, 'Automatic')
    [first, last, step] = ti92LinkedTableRange(state, first, last, step);
  end
  if any(~isfinite([first last step])) || ~isscalar(first) || ~isscalar(last) || ...
      ~isscalar(step) || step == 0 || (last - first) * step < 0
    error('calculator:Ti:tableStep', 'Step does not move from Start toward End.');
  end
  values = first:step:last;
  if isempty(values) || numel(values) > 500
    error('calculator:Ti:tableTooLarge', 'Table is limited to 500 rows.');
  end
end

function [first, last, step] = ti92LinkedTableRange(state, first, last, step)
  mode = state.graphMode;
  if strcmp(mode, 'Function')
    first = state.controls.xMin.Value;
    last = state.controls.xMax.Value;
    step = (last - first) / 238;
  elseif strcmp(mode, 'Parametric')
    first = state.graphEnvironment.tmin;
    last = state.graphEnvironment.tmax;
    step = state.graphEnvironment.tstep;
  elseif strcmp(mode, 'Polar')
    first = state.graphEnvironment.qmin;
    last = state.graphEnvironment.qmax;
    step = state.graphEnvironment.qstep;
  end
end

function value = ti92TableVector(expression, variableName, variableValue)
  try
    eval([variableName, ' = variableValue;']);
    value = eval(char(expression));
    if isscalar(value)
      value = repmat(value, size(variableValue));
    end
    if ~isnumeric(value) || numel(value) ~= numel(variableValue)
      error('calculator:Ti:tableSizeInvalidVectorizedTableResult', 'Invalid vectorized table result.');
    end
  catch
    value = zeros(size(variableValue));
    for k = 1:numel(variableValue)
      eval([variableName, ' = variableValue(k);']);
      sample = eval(char(expression));
      if ~isnumeric(sample) || ~isscalar(sample)
        error('calculator:Ti:tableSizeExpressionReturnOneValue', 'The expression must return one value per row.');
      end
      value(k) = sample;
    end
  end
  value = reshape(value, size(variableValue));
end

function value = ti92TableSurface(expression, x, y)
  value = eval(char(expression));
  if isscalar(value)
    value = repmat(value, size(x));
  end
  if ~isnumeric(value) || ~isequal(size(value), size(x))
    error('calculator:Ti:tableSizeSurfaceExpressionMatchGenerated', 'A surface expression must match the generated grid.');
  end
end

function columns = ti92OdeTableColumns(count)
  columns = cell(1, count + 1);
  columns{1} = 't';
  for k = 1:count
    columns{k + 1} = ['y', num2str(k)];
  end
end

function ti92RequireTableResult(ok, message)
  if ~ok
    error('calculator:Ti:tableGeneration', message);
  end
end
%=============================================================================
