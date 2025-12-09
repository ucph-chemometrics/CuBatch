function [mi]= check(mi);

mainfig=findobj('userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

% verification of modelin
if ischar(mi.valmethod.name)
    switch mi.valmethod.name    
        case {'cv','none'},
        otherwise
            mi.valmethod.name='none';
    end;
else
    mi.valmethod.name='none'; 
end;
if ischar(mi.options.algorithm.name)
    switch mi.options.algorithm.name    
        case {'svd','Nipals'},
        otherwise
            mi.options.algorithm.name='svd';
    end;
else
    mi.options.algorithm.name='svd'; 
end;
if length(mi.options.algorithm.maxiter)>1,
    mi.options.algorithm.maxiter=300;
end;

% verification de PlotStr
spl=getappdata(mainfig,'PlotStr');
if ischar(spl.type)%verification du type de plot
switch spl.type    
    case {'xmoX','xmoY','xmoPxY','xmoQxY','exvX','exvY','resX','resY','resPxY','resQxY','modX','modY','varori','lineoripred'},
    otherwise
        spl.type='modY';
end;
else
   spl.type='modY'; 
end;


setappdata(mainfig,'PlotStr',spl);