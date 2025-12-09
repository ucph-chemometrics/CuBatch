function [mi]= check(mi);

mainfig=findobj(0,'type','figure','userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

if isempty(mi.options.algorithm.constants),
    mi.options.algorithm.constants=1;,
end;
if length(mi.options.algorithm.maxiter)>1,
    mi.options.algorithm.maxiter=300;
end;



% verification de PlotStr
spl=getappdata(mainfig,'PlotStr');
if ischar(spl.type)%verification du type de plot
switch spl.type    
    case {'xmo','exv','res','mod','bplot','qual','sse'},
    otherwise
        spl.type='mod';
end;
else
   spl.type='mod'; 
end;

setappdata(mainfig,'PlotStr',spl);