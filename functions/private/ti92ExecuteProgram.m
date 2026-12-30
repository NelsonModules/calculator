%=============================================================================
function [ok, output, translated] = ti92ExecuteProgram(code, language, inputs)
  if nargin < 3
    inputs = '';
  end
  translatedCode = char(code);
  assignin('base', 'ti92__translatedProgram', translatedCode);
  try
    calculator.IO('reset');
    calculator.Menu('prepare');
    assignin('base', 'errornum', 0);
    if ti92HasProgramFigure()
      assignin('base', 'ti92__subprogramDepth', 0);
    end
    ti92AssignProgramInputs(inputs);
    if strcmp(char(language), 'TI-BASIC')
      translatedCode = ti92TranslateTiBasic(code);
      assignin('base', 'ti92__translatedProgram', translatedCode);
    end
    output = evalc('evalin(''base'', translatedCode);');
    ioOutput = calculator.IO('render');
    if ~isempty(ioOutput)
      if isempty(strtrim(output))
        output = ioOutput;
      else
        output = [strtrim(output), newline, ioOutput];
      end
    end
    ti92ClearProgramControlState();
    if isempty(strtrim(output))
      output = 'Program completed.';
    end
    ok = true;
  catch e
    ti92ClearProgramControlState();
    assignin('base', 'errornum', calculator.ErrorNumber(e));
    output = e.message;
    ok = false;
  end
  translated = evalin('base', 'ti92__translatedProgram');
  evalin('base', 'clear(''ti92__translatedProgram'')');
end
%=============================================================================
