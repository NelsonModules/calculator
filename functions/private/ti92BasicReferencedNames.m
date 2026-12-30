%=============================================================================
function names = ti92BasicReferencedNames(source)
  text = regexprep(char(source), '"[^"]*"', ' ');
  text = regexprep(text, '''[^'']*''', ' ');
  tokens = regexp(text, '[A-Za-z][A-Za-z0-9_]*', 'match');
  reserved = {'if', 'then', 'elseif', 'else', 'endif', 'for', 'endfor', ...
  'while', 'endwhile', 'loop', 'endloop', 'try', 'endtry', 'exit', 'cycle', ...
  'disp', 'local', 'define', 'prgm', 'endprgm', 'func', 'endfunc', ...
  'return', 'stop', 'goto', 'lbl', 'prompt', 'input', 'request', ...
  'output', 'text', 'pause', 'clrio', 'clrhome', 'delvar', 'clrlist', ...
  'sorta', 'sortd', 'fill', 'randseed', 'sendcalc', 'sendchat', 'getcalc', ...
  'true', 'false'};
  names = {};
  for k = 1:numel(tokens)
    name = tokens{k};
    if any(strcmpi(reserved, name)) || any(strcmpi(names, name))
      continue
    end
    names{end + 1} = name;
  end
end
%=============================================================================
