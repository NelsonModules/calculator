%=============================================================================
function state = ti92SetGraphSystemValue(state, name, value)
  if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error('calculator:Ti:graphSystemValueGraphSystemValuesFinite', 'Graph system values must be finite real numeric scalars.');
  end
  value = double(value);
  if strcmp(name, 'xmin')
    state.controls.xMin.Value = value;
  elseif strcmp(name, 'xmax')
    state.controls.xMax.Value = value;
  elseif strcmp(name, 'ymin')
    state.controls.yMin.Value = value;
  elseif strcmp(name, 'ymax')
    state.controls.yMax.Value = value;
  elseif any(strcmp(name, {'deltax', 'dx'}))
    ti92RequirePositiveGraphSystemValue(value, name);
    state.controls.xMax.Value = state.controls.xMin.Value + value * 238;
  elseif any(strcmp(name, {'deltay', 'dy'}))
    ti92RequirePositiveGraphSystemValue(value, name);
    state.controls.yMax.Value = state.controls.yMin.Value + value * 102;
  elseif strcmp(name, 'tblstart')
    state.controls.tableStart.Value = value;
  elseif any(strcmp(name, {'deltatbl', 'dtbl', '@tbl'}))
    if value == 0
      error('calculator:Ti:graphSystemValueSNonzero', '%s must be nonzero.', name);
    end
    state.controls.tableStep.Value = value;
  elseif strcmp(name, 'tblinput')
    state.controls.tableManualX.Value = value;
  elseif any(strcmp(name, {'xc', 'yc'}))
    error('calculator:Ti:graphSystemReadOnly', '%s is read-only.', name);
  else
    state = ti92SetStoredGraphSystemValue(state, name, value);
  end
end

function state = ti92SetStoredGraphSystemValue(state, name, value)
  positive = {'xscl', 'yscl', 'xres', 'xfact', 'yfact', 'tstep', ...
    'qstep', 'zscl', 'ncontour', 'plotstep'};
  integers = {'xres', 'ncontour', 'nmin', 'nmax', 'plotstrt', 'plotstep'};
  if any(strcmp(name, positive))
    ti92RequirePositiveGraphSystemValue(value, name);
  end
  if any(strcmp(name, integers)) && value ~= round(value)
    error('calculator:Ti:graphSystemValueSInteger', '%s must be an integer.', name);
  end
  state.graphEnvironment.(name) = value;
  state = ti92SyncGraphSystemControls(state, name, value);
end

function state = ti92SyncGraphSystemControls(state, name, value)
  if strcmp(name, 'nmin')
    state.controls.sequenceFirst.Value = value;
  elseif strcmp(name, 'nmax')
    state.controls.sequenceLast.Value = value;
  elseif any(strcmp(name, {'tmin', 'tmax'})) && ...
      strcmp(state.controls.advancedGraphMode.Value, 'Parametric')
    state = ti92SetAdvancedRangeControl(state, name, value, 't');
  elseif any(strcmp(name, {'qmin', 'qmax'})) && ...
      strcmp(state.controls.advancedGraphMode.Value, 'Polar')
    state = ti92SetAdvancedRangeControl(state, name, value, 'q');
  end
end

function state = ti92SetAdvancedRangeControl(state, name, value, prefix)
  if strcmp(name, [prefix, 'min'])
    state.controls.advancedStart.Value = value;
  else
    state.controls.advancedEnd.Value = value;
  end
end

function ti92RequirePositiveGraphSystemValue(value, name)
  if value <= 0
    error('calculator:Ti:graphSystemValueSPositive', '%s must be positive.', name);
  end
end
%=============================================================================
