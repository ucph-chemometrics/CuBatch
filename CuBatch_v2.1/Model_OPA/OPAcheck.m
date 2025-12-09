function [ModelIn,ModelOut,PlotStr]= OPAcheck(ModelIn,ModelOut,PlotStr);

mainfig=findobj('userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

% verification of ModelIn

% verification of PlotStr
spl=getappdata(mainfig,'PlotStr');

if ischar(spl.type) %verification of plot type
    switch spl.type    
    case {'xmo','exv','res','mod'},
    otherwise
        spl.type='mod';
end;
else
   spl.type='mod'; 
end;
setappdata(mainfig,'PlotStr',spl);

