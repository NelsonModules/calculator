%=============================================================================
function text = ti92LinkReportText(report)
  text = ['Received ', int2str(report.imported), ', skipped ', ...
    int2str(report.skipped), ', renamed ', int2str(report.renamed), '.'];
  if ~isempty(report.messages)
    text = [text, ' ', strjoin(report.messages, ' ')];
  end
end
%=============================================================================
