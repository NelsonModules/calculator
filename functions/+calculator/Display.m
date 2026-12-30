%=============================================================================
function Display(screenName)
  narginchk(1, 1);
  screenName = lower(char(screenName));
  if ~any(strcmp(screenName, {'home', 'g', 'tbl', 'graph', 'table'}))
    error('calculator:Ti:displayScreen', 'Unknown calculator display screen.');
  end
  ti92ProgramDisplayFigure(screenName);
end
%=============================================================================
