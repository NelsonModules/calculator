%=============================================================================
function value = ti92GraphSystemValue(state, name)
  c = state.controls;
  environment = state.graphEnvironment;
  if strcmp(name, 'xmin')
    value = c.xMin.Value;
  elseif strcmp(name, 'xmax')
    value = c.xMax.Value;
  elseif strcmp(name, 'ymin')
    value = c.yMin.Value;
  elseif strcmp(name, 'ymax')
    value = c.yMax.Value;
  elseif any(strcmp(name, {'deltax', 'dx'}))
    value = (c.xMax.Value - c.xMin.Value) / 238;
  elseif any(strcmp(name, {'deltay', 'dy'}))
    value = (c.yMax.Value - c.yMin.Value) / 102;
  elseif strcmp(name, 'tblstart')
    value = c.tableStart.Value;
  elseif any(strcmp(name, {'deltatbl', 'dtbl', '@tbl'}))
    value = c.tableStep.Value;
  elseif strcmp(name, 'tblinput')
    value = c.tableManualX.Value;
  elseif strcmp(name, 'xc')
    value = ti92TraceCoordinate(state, 'x');
  elseif strcmp(name, 'yc')
    value = ti92TraceCoordinate(state, 'y');
  else
    value = environment.(name);
  end
end

function value = ti92TraceCoordinate(state, axisName)
  value = state.controls.graphAnalysisX.Value;
  if ~isfield(state, 'graphTraceX') || isempty(state.graphTraceX)
    if strcmp(axisName, 'y')
      value = 0;
    end
    return
  end
  index = state.graphTraceIndex;
  fn = state.graphTraceFunction;
  if strcmp(axisName, 'x')
    value = state.graphTraceX{fn}(index);
  else
    value = state.graphTraceY{fn}(index);
  end
end
%=============================================================================
