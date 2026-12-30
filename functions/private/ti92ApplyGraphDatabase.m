%=============================================================================
function state = ti92ApplyGraphDatabase(state, database)
  if ~ti92IsGraphDatabase(database)
    error('calculator:Ti:graphDatabaseInvalidGraphDatabase', 'Invalid graph database.');
  end
  settings = database.settings;
  required = {'graphMode', 'angleMode', 'complexFormat'};
  if ~all(isfield(settings, required))
    error('calculator:Ti:graphDatabaseGraphDatabaseSettingsIncomplete', 'Graph database settings are incomplete.');
  end
  state.graphMode = settings.graphMode;
  state.angleMode = settings.angleMode;
  state.complexFormat = settings.complexFormat;
  state.controls.modeGraphMode.Value = state.graphMode;
  state.controls.modeAngleMode.Value = state.angleMode;
  state.controls.toolsAngleMode.Value = state.angleMode;
  state.controls.modeComplexFormat.Value = state.complexFormat;
  state.controls.toolsComplexFormat.Value = state.complexFormat;
  state = ti92RestoreGraphSession(state, database.graph);
  if isfield(database, 'advanced')
    state.controls = ti92RestoreAdvancedGraphValues( ...
    state.controls, database.advanced);
  end
  if isfield(database, 'sequence')
    state = ti92RestoreGraphSequence(state, database.sequence);
  end
  if isfield(database, 'surface')
    state.controls.surfaceExpression.Value = database.surface.expression;
    state.controls.surfaceRange.Value = database.surface.range;
  end
  state = ti92RestoreGraphTable(state, database);
  state = ti92ClosePlotPair(state, 'graph');
  state = ti92ClosePlotPair(state, 'surface');
end

function state = ti92RestoreGraphSequence(state, values)
  state.controls.sequenceExpression.Value = values.expression;
  state.controls.sequenceInitial.Value = values.initial;
  state.controls.sequenceFirst.Value = values.first;
  state.controls.sequenceLast.Value = values.last;
end

function state = ti92RestoreGraphTable(state, database)
  state.tableGraphMode = '';
  state = ti92ConfigureTableForGraphMode(state);
  if ~isfield(database, 'table')
    return
  end
  values = database.table;
  state.controls.tableStart.Value = values.first;
  state.controls.tableEnd.Value = values.last;
  state.controls.tableStep.Value = values.step;
  state.controls.tableManualX.Value = values.manualX;
  if isfield(values, 'graphLink')
    state.tableGraphLink = values.graphLink;
  else
    state.tableGraphLink = false;
  end
  state.controls.tableGraphLink.Value = state.tableGraphLink;
  if strcmp(state.graphMode, 'Function')
    state.controls.tableMode.Value = values.mode;
    state.controls = ti92ConfigureTableMode(state.controls, values.mode);
  end
end
%=============================================================================
