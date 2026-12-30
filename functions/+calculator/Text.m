%=============================================================================
function output = Text(operation, value, varargin)
  narginchk(2, 4);
  operation = lower(char(operation));
  switch operation
    case {'left', 'right', 'mid'}
      output = ti92BasicTextSlice(operation, value, varargin{:});
    case 'instring'
      output = ti92BasicInString(value, varargin{:});
    case 'char'
      if ~isempty(varargin)
        error('calculator:Ti:textArgumentsCharAcceptsOneValue', 'char accepts one value.');
      end
      output = ti92BasicChar(value);
    case 'ord'
      if ~isempty(varargin)
        error('calculator:Ti:textArgumentsOrdAcceptsOneValue', 'ord accepts one value.');
      end
      output = ti92BasicOrd(value);
    case 'rotate'
      output = ti92BasicRotate(value, varargin{:});
    case 'shift'
      output = ti92BasicShift(value, varargin{:});
    otherwise
      error('calculator:Ti:textOperation', 'Unknown text or list operation.');
  end
end
%=============================================================================
