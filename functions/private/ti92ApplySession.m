%=============================================================================
function state = ti92ApplySession(state, session)
  if ~isstruct(session) || ~isfield(session, 'version')
    error('calculator:Ti:sessionFormatInvalidCalculatorSessionFile', 'Invalid calculator session file.');
  end
  settings = session.settings;
  state.angleMode = settings.angleMode;
  state.resultMode = settings.resultMode;
  state.numberFormat = settings.numberFormat;
  state.displayDigits = max(0, min(12, round(settings.displayDigits)));
  if isfield(settings, 'displayFormat')
    state.displayFormat = settings.displayFormat;
  else
    state.displayFormat = 'Float';
  end
  if isfield(settings, 'complexFormat')
    state.complexFormat = settings.complexFormat;
  else
    state.complexFormat = 'Rectangular';
  end
  if isfield(settings, 'vectorFormat')
    state.vectorFormat = settings.vectorFormat;
  else
    state.vectorFormat = 'Rectangular';
  end
  if isfield(settings, 'graphMode')
    state.graphMode = settings.graphMode;
  else
    state.graphMode = 'Function';
  end
  state.graphMode2 = 'Function';
  state.numberOfGraphs = 1;
  state.prettyPrint = true;
  state.baseMode = 'Dec';
  if isfield(settings, 'graphMode2')
    state.graphMode2 = settings.graphMode2;
  end
  if isfield(settings, 'numberOfGraphs')
    state.numberOfGraphs = settings.numberOfGraphs;
  end
  if isfield(settings, 'prettyPrint')
    state.prettyPrint = settings.prettyPrint;
  end
  if isfield(settings, 'baseMode')
    state.baseMode = settings.baseMode;
  end
  if isfield(settings, 'displayContrast')
    state.displayContrast = settings.displayContrast;
  else
    state.displayContrast = 6;
  end
  state.controls.toolsAngleMode.Value = state.angleMode;
  state.controls.modeAngleMode.Value = state.angleMode;
  state.controls.toolsResultMode.Value = state.resultMode;
  state.controls.modeResultMode.Value = state.resultMode;
  state.controls.toolsNumberFormat.Value = state.numberFormat;
  state.controls.modeNumberFormat.Value = state.numberFormat;
  state.controls.toolsDisplayDigits.Value = state.displayDigits;
  state.controls.modeDisplayDigits.Value = state.displayDigits;
  state.controls.toolsComplexFormat.Value = state.complexFormat;
  state.controls.modeComplexFormat.Value = state.complexFormat;
  state.controls.modeVectorFormat.Value = state.vectorFormat;
  state.controls.modeGraphMode.Value = state.graphMode;
  state.controls.modeBaseMode.Value = state.baseMode;
  state = ti92ApplyDisplayContrast(state, state.displayContrast);

  state.controls.input.Value = session.home.input;
  state.history = session.home.history;
  state.entryHistory = session.home.entryHistory;
  if isfield(session.home, 'answerHistory')
    state.answerHistory = ti92UnpackAnswerHistory(session.home.answerHistory);
  else
    state.answerHistory = {};
  end
  state.entryIndex = numel(state.entryHistory) + 1;
  ti92SetHistoryControl(state.controls.history, state.history);
  ti92SetHistoryControl(state.controls.homeMirror, state.history);
  state = ti92RestoreGraphSession(state, session.graph);
  state = ti92RestoreTwoGraphSession(state, session);
  state = ti92RestoreGraphPictureSession(state, session);
  state = ti92RestoreEditorSession(state, session);
  if isfield(session, 'apps')
    state = ti92RestoreApplicationValues(state, session.apps);
  end
  if isfield(session, 'varLink')
    state.varLinkEntries = session.varLink.entries;
    state.varLinkFolders = session.varLink.folders;
    if isfield(session.varLink, 'currentFolder')
      state.currentFolder = session.varLink.currentFolder;
    else
      state.currentFolder = 'main';
    end
  end
  state = ti92RestoreCustomMenuSession(state, session);
  ti92RestoreWorkspace(session.workspace);
  state = ti92RefreshVariableControls(state, '', 'Session variables restored.');
  state = ti92RefreshGraphPictureList(state);
  state = ti92RestoreSplitSession(state, session);
end

function state = ti92RestoreCustomMenuSession(state, session)
  if isfield(session, 'customMenu')
    state.customMenuEnabled = session.customMenu.enabled;
    state.customMenuDefinitions = session.customMenu.definitions;
  else
    state.customMenuEnabled = false;
    state.customMenuDefinitions = ti92DefaultCustomMenu();
  end
  state.controls.customMenuToggle.Value = state.customMenuEnabled;
  state.controls.customMenuTable.Data = ...
  ti92CustomMenuData(state.customMenuDefinitions);
  state.controls.customMenuPopup.Visible = 'off';
  state = ti92RefreshFunctionKeys(state);
end

function state = ti92RestoreEditorSession(state, session)
  state.controls.dataName.Value = session.data.name;
  state.controls.dataType.Value = session.data.type;
  state.controls.dataTable.Data = session.data.values;
  columns = size(session.data.values, 2);
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(session.data.values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.statisticsX.Value = session.statistics.x;
  state.controls.statisticsY.Value = session.statistics.y;
  if isfield(session.statistics, 'frequency')
    state.controls.statisticsFrequency.Value = session.statistics.frequency;
  else
    state.controls.statisticsFrequency.Value = '[]';
  end
  if isfield(session.statistics, 'mask')
    state.controls.statisticsMask.Value = session.statistics.mask;
  else
    state.controls.statisticsMask.Value = '[]';
  end
  if isfield(session.statistics, 'lastText')
    state.lastStatisticsText = session.statistics.lastText;
    state.lastStatisticsResult = session.statistics.lastResult;
    state.lastStatisticsValid = session.statistics.lastValid;
    state.controls.statisticsOutput.Text = state.lastStatisticsText;
  end
  if isfield(session.statistics, 'plots')
    state.statPlots = session.statistics.plots;
  end
  state.controls.programLanguage.Value = session.program.language;
  state.controls.programInputs.Value = session.program.inputs;
  state.controls.programInput.Value = session.program.code;
  state.controls.textName.Value = session.text.name;
  state.controls.textMode.Value = session.text.mode;
  state.controls.textDocument.Value = session.text.document;
end

function state = ti92RestoreApplicationValues(state, apps)
  c = state.controls;
  c = ti92RestoreAdvancedGraphValues(c, apps.advancedGraph);
  c.symbolicExpression.Value = apps.algebra.expression;
  c.symbolicVariable.Value = apps.algebra.variable;
  c.symbolicPoint.Value = apps.algebra.point;
  if isfield(apps.algebra, 'operation')
    c.symbolicOperation.Value = apps.algebra.operation;
  else
    c.symbolicOperation.Value = 'Common denominator';
  end
  c.polyCoefficients.Value = apps.algebra.coefficients;
  c.polyX.Value = apps.algebra.x;
  [c, state.matrixResult] = ti92RestoreMatrixValues(c, apps.matrix);
  if isfield(apps, 'lists')
    [c, state.listResult] = ti92RestoreListValues(c, apps.lists);
  end
  if isfield(apps, 'vectors')
    [c, state.vectorResult] = ti92RestoreVectorValues(c, apps.vectors);
  end
  if isfield(apps, 'polynomials')
    [c, state.polynomialResult] = ti92RestorePolynomialValues(c, apps.polynomials);
  end
  if isfield(apps, 'conics')
    [c, state.conicResult] = ti92RestoreConicValues(c, apps.conics);
  end
  if isfield(apps, 'sequences')
    [c, state.sequenceResult] = ti92RestoreSequenceValues(c, apps.sequences);
  end
  if isfield(apps, 'transforms')
    [c, state.transformResult] = ti92RestoreTransformValues(c, apps.transforms);
  end
  if isfield(apps, 'odeAnalysis')
    [c, state.odeAnalysisResult] = ti92RestoreOdeAnalysisValues(c, apps.odeAnalysis);
  end
  c.tableExpression.Value = apps.table.expression;
  c.tableStart.Value = apps.table.first;
  c.tableEnd.Value = apps.table.last;
  c.tableStep.Value = apps.table.step;
  if isfield(apps.table, 'mode')
    c.tableMode.Value = apps.table.mode;
  else
    c.tableMode.Value = 'Automatic';
  end
  if isfield(apps.table, 'manualX')
    c.tableManualX.Value = apps.table.manualX;
  else
    c.tableManualX.Value = 0;
  end
  if isfield(apps.table, 'graphLink')
    state.tableGraphLink = apps.table.graphLink;
  else
    state.tableGraphLink = false;
  end
  c.tableGraphLink.Value = state.tableGraphLink;
  c = ti92ConfigureTableMode(c, char(c.tableMode.Value));
  if isfield(apps.table, 'values')
    state.tableData = apps.table.values;
    c.tableOutput.Data = apps.table.values;
  end
  if isfield(apps.table, 'graphMode')
    state.tableGraphMode = apps.table.graphMode;
  else
    state.tableGraphMode = 'Function';
  end
  if isfield(apps.table, 'columns')
    c.tableOutput.ColumnName = apps.table.columns;
    c.tableOutput.ColumnSortable = true(1, numel(apps.table.columns));
  else
    c.tableOutput.ColumnName = {'x', 'y'};
  end
  [c, state.solverResult] = ti92RestoreSolverValues(c, apps.solver);
  c.baseA.Value = apps.bases.a;
  c.baseB.Value = apps.bases.b;
  c.baseBits.Value = apps.bases.bits;
  c = ti92RestoreUnitValues(c, apps.units);
  c.constantName.Value = apps.units.constant;
  if isfield(apps.units, 'system')
    state.unitSystem = apps.units.system;
    state.unitDefaults = apps.units.defaults;
  else
    state.unitSystem = 'SI';
    state.unitDefaults = ti92DefaultUnitSettings('SI');
  end
  c.unitTitle.Text = ['Unit conversion [', state.unitSystem, ']'];
  c.geometryA.Value = apps.geometry.a;
  c.geometryB.Value = apps.geometry.b;
  if isfield(apps.geometry, 'parameter')
    c.geometryParameter.Value = apps.geometry.parameter;
  end
  if isfield(apps.geometry, 'operation')
    c.geometryOperation.Value = apps.geometry.operation;
  end
  if isfield(apps.geometry, 'objects')
    state.geometryObjects = apps.geometry.objects;
    c.geometryObjectList.Items = ti92GeometryObjectItems(state.geometryObjects);
    c.geometryObjectList.Value = c.geometryObjectList.Items{1};
  end
  c.financePV.Value = apps.finance.pv;
  c.financeFV.Value = apps.finance.fv;
  c.financeRate.Value = apps.finance.rate;
  c.financePeriods.Value = apps.finance.periods;
  c.financePayment.Value = apps.finance.payment;
  if isfield(apps.finance, 'paymentsPerYear')
    c.financePaymentsPerYear.Value = apps.finance.paymentsPerYear;
  end
  if isfield(apps.finance, 'timing')
    c.financeTiming.Value = apps.finance.timing;
  end
  if isfield(apps.finance, 'schedule')
    state.financeSchedule = apps.finance.schedule;
  end
  if isfield(apps, 'cashFlow')
    c.cashFlowValues.Value = apps.cashFlow.values;
    c.cashFlowRate.Value = apps.cashFlow.rate;
    c.cashFlowPeriodsPerYear.Value = apps.cashFlow.periodsPerYear;
    if isfield(apps.cashFlow, 'schedule')
      state.cashFlowSchedule = apps.cashFlow.schedule;
      [tableData, rowNames] = ti92CashFlowTableData(apps.cashFlow.schedule);
      c.cashFlowTable.Data = tableData;
      c.cashFlowTable.RowName = rowNames;
    end
  end
  c.probabilityMode.Value = apps.probability.mode;
  c.probabilityX.Value = apps.probability.x;
  c.probabilityP1.Value = apps.probability.p1;
  c.probabilityP2.Value = apps.probability.p2;
  if isfield(apps.probability, 'count')
    c.probabilityCount.Value = apps.probability.count;
  end
  c.numberTheoryA.Value = apps.numberTheory.a;
  c.numberTheoryB.Value = apps.numberTheory.b;
  c.inferenceMode.Value = apps.statistics.inferenceMode;
  c.inferenceAlpha.Value = apps.statistics.alpha;
  if isfield(apps.statistics, 'parameter')
    c.inferenceParameter.Value = apps.statistics.parameter;
  else
    c.inferenceParameter.Value = '[]';
  end
  if isfield(apps.statistics, 'fitModel')
    c.statisticsFitModel.Value = apps.statistics.fitModel;
  end
  c = ti92ConfigureInferenceMode(c);
  c.surfaceExpression.Value = apps.surface.expression;
  c.surfaceRange.Value = apps.surface.range;
  [c, state.calculusResult] = ti92RestoreCalculusValues(c, apps.calculus);
  state.controls = c;
end

function ti92RestoreWorkspace(workspace)
  names = fieldnames(workspace);
  for k = 1:numel(names)
    value = ti92UnpackPersistableValue(workspace.(names{k}));
    assignin('base', names{k}, value);
  end
end
%=============================================================================
