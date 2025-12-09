function [mi]= check(mi);

mainfig=findobj('userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

%verification de ModelIn
if length(mi.options.algorithm.maxiter)>1,
    mi.options.algorithm.maxiter=300;
end;



% verification de PlotStr
spl=getappdata(mainfig,'PlotStr');
if ischar(spl.type)%verification du type de plot
switch spl.type    
    case {'xmo','exvy','exvyvi','exvyvio','res','mod','reg','lineoripred'},
    otherwise
        spl.type='mod';
end;
else
   spl.type='mod'; 
end;

setappdata(mainfig,'PlotStr',spl);