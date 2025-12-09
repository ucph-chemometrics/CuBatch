function [mi,mo,spl]= check(mi,mo,spl);

mainfig=findobj('userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

% clear projected points


% verification of modelin
if ischar(mi.valmethod.name)
    switch mi.valmethod.name    
        case {'nboo','rboo','none'},
        otherwise
            mi.valmethod.name='none';
    end;
else
    mi.valmethod.name='none'; 
end;
if ischar(mi.options.algorithm.name)
    switch mi.options.algorithm.name    
        case {'SVD','Nipals'},
        otherwise
            mi.options.algorithm.name='SVD';
    end;
else
    mi.options.algorithm.name='SVD'; 
end;
if length(mi.options.algorithm.maxiter)>1,
    mi.options.algorithm.maxiter=300;
end;

% verification de PlotStr
spl=getappdata(mainfig,'PlotStr');
if ischar(spl.type)%verification du type de plot
switch spl.type    
    case {'xmo','exv','res','mod'},
    otherwise
        spl.type='mod';
end;
else
   spl.type='mod'; 
end;
setappdata(mainfig,'PlotStr',spl);

