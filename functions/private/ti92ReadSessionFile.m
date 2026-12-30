%=============================================================================
function session = ti92ReadSessionFile(filename)
  loaded = load(char(filename), '-mat');
  if ~isfield(loaded, 'session')
    error('calculator:Ti:sessionFormatFileDoesNotContain', 'File does not contain a calculator session.');
  end
  session = loaded.session;
end
%=============================================================================
