function [mi,mo,spl]= checkp(mi,mo,spl);

%  check for plot window
mainfig=findobj('userdata','Cubatch');

% sweep other windows
delete(findobj('userdata','window'));

% fixed bug PCA "all"
if spl.factors(1)>size(mo.model.xfactors{1},2) & spl.plotdims>1,
    spl.factors=[1,2,3];
elseif spl.factors(1)>size(mo.model.xfactors{1},2)+1 & spl.plotdims==1,
    spl.factors=[1,2,3];
end;
if ~ischar(spl.color), %color
    spl.color='r';
end;

if length(spl.nummode)<2,
    if spl.factors(1)>size(mo.model.xfactors{spl.nummode},2),
        if spl.plotdims>1,
            spl.factors(1)=1;
        elseif spl.factors(1)>size(mo.model.xfactors{1},2)+1 & spl.plotdims==1,
            spl.factors(1)=1;
        end; 
    end;
    if spl.factors(2)>mi.nbfactors.min(spl.nummode),
        spl.factors(2)=2;
    end;
    if spl.factors(3)>mi.nbfactors.min(spl.nummode),
        spl.factors(3)=3;
    end;
elseif length(spl.nummode)>1 | mi.valmathod.bootstrap>0,
    spl.factors=[1 2 3];
end;