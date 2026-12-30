%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
filename = fullfile(ti92TempDirectory(), 'ti92_close_cleanup.tmp');
fid = fopen(filename, 'wt');
fprintf(fid, 'temporary plot data');
fclose(fid);

fig = Ti('Visible', 'off');
assert_istrue(isa(fig.CloseRequestFcn, 'function_handle'));
assert_istrue(isa(fig.DeleteFcn, 'function_handle'));
state = fig.UserData;
state.graphRenderFile = filename;
fig.UserData = state;
feval(fig.CloseRequestFcn, fig, []);
assert_isfalse(isfile(filename));
assert_isfalse(isgraphics(fig));

fid = fopen(filename, 'wt');
fprintf(fid, 'temporary plot data');
fclose(fid);
fig = Ti('Visible', 'off');
state = fig.UserData;
state.graphRenderFile = filename;
fig.UserData = state;
delete(fig);
assert_isfalse(isfile(filename));
assert_isfalse(isgraphics(fig));
%=============================================================================
