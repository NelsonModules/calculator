%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
evalin('base', ['clear(''ti92_pic_test'', ''ti92_pic_crop'', ', ...
  '''ti92_pic_command'', ''ti92_pic_new'', ''ti92_pic_new_cmd'', ', ...
  '''ti92_cycle_1'', ''ti92_cycle_2'', ''ti92_cycle_3'', ', ...
  '''ti92_series21'', ''ti92_series22'')']);
fig = Ti('Visible', 'off');
state = fig.UserData;
assert_istrue(isfield(state.controls, 'graphPictureTab'));
assert_isequal(state.controls.graphPictureMode.Items, {'OR', 'Replace', 'AND', 'XOR'});
assert_isequal(size(state.controls.graphPicturePreview.Icon), [206 288 3]);
assert_isequal(state.controls.graphPictureCycleButton.Text, 'Cycle');

ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
sourceImage = state.controls.graphImageControl.CData;
assert_istrue(~isempty(sourceImage));
[state, message] = ti92StoreGraphPicture(state, 'ti92_pic_test');
fig.UserData = state;
picture = evalin('base', 'ti92_pic_test');
assert_istrue(ti92IsGraphPicture(picture));
assert_isequal(picture.image, sourceImage);
assert_isequal(message, 'Stored graph picture ti92_pic_test.');
assert_istrue(any(strcmp(state.controls.graphPictureList.Items, 'ti92_pic_test')));
info = evalin('base', 'whos(''ti92_pic_test'')');
assert_isequal(ti92VariableType(info), 'Graph Pic');

state.controls.graphImageControl.CData = uint8(zeros(size(sourceImage)));
fig.UserData = state;
feval(state.controls.graphPicturePreview.ButtonPushedFcn, ...
  state.controls.graphPicturePreview, []);
state = fig.UserData;
assert_isequal(state.graphPictureImage, ti92GraphPictureBytes(sourceImage));
assert_isequal(state.controls.graphPictureStatus.Text, ...
  'OR graph picture ti92_pic_test.');

[state, message] = ti92StoreGraphPicture(state, 'ti92_pic_crop', [10 20 30 40]);
cropPicture = evalin('base', 'ti92_pic_crop');
assert_isequal(cropPicture.image, sourceImage(11:50, 21:50, :));
assert_isequal(size(cropPicture.image), [40 30 3]);

state.controls.graphImageControl.CData = uint8(zeros(size(sourceImage)));
[state, message] = ti92RecallGraphPicture(state, 'ti92_pic_test', 'Replace');
assert_isequal(state.graphPictureImage, ti92GraphPictureBytes(sourceImage));
assert_isequal(message, 'Replace graph picture ti92_pic_test.');

state.controls.graphImageControl.CData = uint8(zeros(size(sourceImage)));
[state, message] = ti92RecallGraphPicture(state, 'ti92_pic_test', 'OR');
assert_isequal(state.graphPictureImage, ti92GraphPictureBytes(sourceImage));
assert_isequal(message, 'OR graph picture ti92_pic_test.');

white = uint8(ones(size(sourceImage)) * 255);
state.controls.graphImageControl.CData = white;
[state, message] = ti92RecallGraphPicture(state, 'ti92_pic_test', 'AND');
assert_isequal(state.graphPictureImage, bitand(white, sourceImage));
assert_isequal(message, 'AND graph picture ti92_pic_test.');

state.controls.graphImageControl.CData = sourceImage;
[state, message] = ti92RecallGraphPicture(state, 'ti92_pic_test', 'XOR');
assert_istrue(all(state.graphPictureImage(:) == 0));
assert_isequal(message, 'XOR graph picture ti92_pic_test.');

state.controls.graphImageControl.CData = uint8(zeros(size(sourceImage)));
[state, message] = ti92RecallGraphPicture(state, 'ti92_pic_crop', 'OR', [5 7]);
placed = uint8(zeros(size(sourceImage)));
placed(6:45, 8:37, :) = ti92GraphPictureBytes(cropPicture.image);
assert_isequal(state.graphPictureImage, placed);
assert_isequal(state.controls.graphPicturePosition.Value, '[5 7]');

state.controls.graphImageControl.CData = sourceImage;
state.controls.input.Value = 'StoPic(ti92_pic_command)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
commandPicture = evalin('base', 'ti92_pic_command');
assert_istrue(ti92IsGraphPicture(commandPicture));
state.controls.graphImageControl.CData = uint8(zeros(size(sourceImage)));
state.controls.input.Value = 'RclPic ti92_pic_command';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.graphPictureImage, commandPicture.image);
state.controls.input.Value = 'RplcPic(ti92_pic_command,0,0)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.graphPictureImage, commandPicture.image);
state.controls.graphImageControl.CData = commandPicture.image;
state.controls.input.Value = 'XorPic(ti92_pic_command)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(all(state.graphPictureImage(:) == 0));

[state, message] = ti92NewGraphPicture( ...
state, [0 0; 1 1; 2 3], 'ti92_pic_new', [3 4]);
newPicture = evalin('base', 'ti92_pic_new');
assert_isequal(size(newPicture.image), [4 5 3]);
assert_istrue(all(newPicture.image(1, 1, :) == 12));
assert_istrue(all(newPicture.image(3, 4, :) == 12));
state.controls.input.Value = ...
'NewPic([0,0;1,2],ti92_pic_new_cmd,2,3)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
newCommandPicture = evalin('base', 'ti92_pic_new_cmd');
assert_isequal(size(newCommandPicture.image), [3 4 3]);

for k = 1:3
  cyclePicture = struct('calculatorType', 'GraphPicture', ...
  'version', 1, 'image', uint8(40 * k * ones(size(sourceImage))));
  assignin('base', ['ti92_cycle_', int2str(k)], cyclePicture);
end
[state, message] = ti92CycleGraphPictures( ...
state, 'ti92_cycle_', 3, 0, 2, -1);
assert_isequal(message, 'Cycled 3 graph pictures 2 time(s).');
assert_istrue(all(state.graphPictureImage(:) == 80));
assert_isfalse(state.graphPictureCycling);
assert_isequal(state.controls.graphPictureCycleButton.Text, 'Cycle');
state.controls.input.Value = 'CyclePic("ti92_cycle_",3,0,1,1)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(all(state.graphPictureImage(:) == 120));
for k = 1:2
  cyclePicture = struct('calculatorType', 'GraphPicture', ...
  'version', 1, 'image', uint8(40 * (k + 3) * ones(size(sourceImage))));
  assignin('base', ['ti92_series2', int2str(k)], cyclePicture);
end
[state, message] = ti92CycleGraphPictures( ...
state, 'ti92_series2', 2, 0, 1, 1);
assert_istrue(all(state.graphPictureImage(:) == 200));

state.controls.graphPictureName.Value = 'ti92_pic_test';
state.controls.graphPictureMode.Value = 'AND';
state.controls.graphPictureCrop.Value = '[1 2 30 40]';
state.controls.graphPicturePosition.Value = '[5 7]';
state.controls.graphPictureCycleCount.Value = 3;
state.controls.graphPictureDelay.Value = 0.1;
state.controls.graphPictureCycleLoops.Value = 2;
state.controls.graphPictureCycleDirection.Value = 'Bounce';
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.graphPicture.name, 'ti92_pic_test');
assert_isequal(session.graphPicture.mode, 'AND');
assert_isequal(session.graphPicture.crop, '[1 2 30 40]');
assert_isequal(session.graphPicture.position, '[5 7]');
assert_isequal(session.graphPicture.count, 3);
assert_isequal(session.graphPicture.wait, 0.1);
assert_isequal(session.graphPicture.cycles, 2);
assert_isequal(session.graphPicture.direction, 'Bounce');
assert_istrue(ti92IsGraphPicture(session.workspace.ti92_pic_test));
clear picture cropPicture commandPicture newPicture newCommandPicture
clear cyclePicture session info placed
evalin('base', ['clear(''ti92_pic_crop'', ''ti92_pic_new'', ', ...
  '''ti92_pic_new_cmd'', ''ti92_cycle_1'', ''ti92_cycle_2'', ''ti92_cycle_3'', ', ...
  '''ti92_series21'', ''ti92_series22'')']);

[state, message] = ti92DeleteGraphPicture(state, 'ti92_pic_test');
assert_isequal(message, 'Deleted graph picture ti92_pic_test.');
assert_isequal(evalin('base', 'exist(''ti92_pic_test'', ''var'')'), 0);
[state, message] = ti92DeleteGraphPicture(state, 'ti92_pic_command');
assert_isequal(state.controls.graphPictureList.Items, {'No pictures'});
assert_isequal(evalin('base', 'exist(''ti92_pic_command'', ''var'')'), 0);
close(fig);
%=============================================================================
