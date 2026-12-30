%=============================================================================
function output = IO(command, varargin)
  persistent ioState
  narginchk(1, 4);
  if isempty(ioState)
    ioState = ti92NewIoState();
  end
  command = lower(char(command));
  output = [];
  switch command
    case 'reset'
      ioState = ti92NewIoState();
    case 'clear'
      title = ioState.title;
      ioState = ti92NewIoState();
      ioState.title = title;
    case 'disp'
      narginchk(2, 2);
      ioState = ti92AppendIoText(ioState, ti92FormatValue(varargin{1}));
    case 'text'
      narginchk(2, 2);
      ioState = ti92AppendIoText(ioState, ti92FormatValue(varargin{1}));
    case 'output'
      narginchk(4, 4);
      row = ti92IoCoordinate(varargin{1}, 8, 'row');
      column = ti92IoCoordinate(varargin{2}, 40, 'column');
      ioState = ti92WriteIoText(ioState, row, column, ...
      ti92FormatValue(varargin{3}));
    case 'dialog'
      narginchk(2, 2);
      ioState = ti92NewIoState();
      ioState.title = ti92FormatValue(varargin{1});
    case 'title'
      narginchk(2, 2);
      ioState.title = ti92FormatValue(varargin{1});
    case 'render'
      output = ti92RenderIo(ioState);
    case 'titlevalue'
      output = ioState.title;
    otherwise
      error('calculator:Ti:ioCommand', 'Unknown Program I/O command: %s', command);
  end
end
%=============================================================================
