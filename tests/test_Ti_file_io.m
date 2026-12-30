%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
textFile = fullfile(tempdir(), 'ti92_text_io_test.txt');
ti92WriteTextFile(textFile, ['line 1', sprintf('\n'), 'line 2']);
text = ti92ReadTextFile(textFile);
assert_isequal(text, ['line 1', sprintf('\n'), 'line 2']);
delete(textFile);
graphFile = fullfile(tempdir(), 'ti92_graph_test.csv');
graphState.graphTraceX = {[0 1 2]};
graphState.graphTraceY = {[0 1 4], [1 2 3]};
graphState.graphTraceLabels = {'x^2', 'x+1'};
ti92WriteGraphCsv(graphFile, graphState);
graphText = ti92ReadTextFile(graphFile);
assert_istrue(contains(graphText, 'x,x^2,x+1'));
assert_istrue(contains(graphText, '2,4,3'));
delete(graphFile);
tableFile = fullfile(tempdir(), 'ti92_table_test.csv');
ti92WriteLabeledMatrixCsv(tableFile, {'x', 'y'}, [1 2; 3 4]);
tableText = ti92ReadTextFile(tableFile);
assert_istrue(startsWith(tableText, ['x,y', sprintf('\n')]));
assert_istrue(contains(tableText, '3,4'));
delete(tableFile);
dataFile = fullfile(tempdir(), 'ti92_data_test.csv');
ti92WriteDataFile(dataFile, [1 2; 3 4]);
assert_isequal(ti92ReadDataFile(dataFile), [1 2; 3 4]);
delete(dataFile);
%=============================================================================
