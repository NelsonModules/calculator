%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
fig = Ti('Visible', 'off');
cleanup = onCleanup(@() closeCalculator(fig));
state = fig.UserData;
assert_istrue(any(strcmp(state.catalogAllItems, 'true')));
assert_istrue(any(strcmp(state.catalogAllItems, 'false')));
assert_istrue(any(strcmp(state.catalogAllItems, 'e')));
assert_istrue(any(strcmp(state.catalogAllItems, 'i')));
assert_istrue(any(strcmp(state.catalogAllItems, 'infinity')));
assert_istrue(any(strcmp(state.catalogAllItems, 'undef')));
assert_istrue(any(strcmp(state.catalogAllItems, '@n1')));
%=============================================================================

function closeCalculator(fig)
  if isgraphics(fig)
    feval(fig.CloseRequestFcn, fig, []);
  end
end
