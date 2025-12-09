function [mi,mo] = acpviapply(mi,mo,spl);


Guinames
mainfig=findobj(0,'type','figure','userdata','Cubatch');
X=getappdata(mainfig,'X');
%try
if length(mo.model) ~= 1  %
    ListProp = {'selectionmode','single','name','Choose model','promptstring','Select the model to apply'};
    ReqTit   = 'Choose model';
    Cont     = cellstr(num2str(cat(1,mo.model.nbfactors)));
    [RankPos,Ok] = listdlg('Liststring',Cont,ListProp{:});
    if ~Ok
        return
    end
end
ListProp          = {'selectionmode','single','name','Load array','promptstring','Select the array to load'};
ReqTit            = 'Load data';
[Xt,Yt,Xfil,Yfil] = deal({});
try
    cd data
    [Xfil{2:-1:1}]    = uigetfile('*.mat',ReqTit);   % chargement des données
    cd ..
catch
    [Xfil{2:-1:1}]    = uigetfile('*.mat',ReqTit);   % chargement des données
end;
RankPos           = 1;
if Xfil{1} ~= 0
    Cont = who('-file',[Xfil{:}]);
    Ok   = 1;
    Sel  = 1;
    if length(Cont) > 1
        [Sel,Ok] = listdlg('Liststring',Cont,ListProp{:});
    end
    if Ok
        Xt   = load([Xfil{:}],Cont{Sel});
        Xt   = getfield(Xt,Cont{Sel});
        if ~isempty(Xt)
            if iscell(Xt)
                if ~isa(Xt{1},'cbdataset'),
                    return;
                else
                    Xn=Xt{1};
                end;
            else 
                if isa(Xt,'cbdataset'),
                    Xn=Xt;
                else
                    Xn=cbdataset(Xt);
                end;
            end;
            
            DimX = size(Xt);
            Nx=length(DimX);
            %--------MODIFICATION BY CD - 29 08 02
            DimM = size(X{1}.data);
            Np=length(DimM);
%             if DimX(2:end) ~= DimM(2:end) & ~(Np==Nx-1 & DimX(2:end) == DimM),
%                 %if assouplissement de la contrainte à faire 
%                 uiwait(errordlg({'The current model cannot be applied to this data set:','the dimensions are not compatible'}))
%                 return
%             end
        else
            return
        end
    else 
        return
    end
else
    return
end
if isempty(mo.prediction.data),
    mo.prediction.data = Xn;
    Rpold=0;
else 
    Rpold=mo.prediction.data.dims;
    mo.prediction.data=cat(1,mo.prediction.data,Xn);
end;

% displayinfo
% displayInfo(gcbf,mo.data.dataset);


% calculate the model
Rp=mo.prediction.data.dims;
Np=length(Rp);
dd=mo.prediction.data.data;
if ndims(dd)>2,  %reshape les cubes si besoin
    Rdd=size(dd);
    dd=reshape(dd,Rdd(1),prod(Rdd(2:ndims(dd))));
end;
if sum([mi.sam(1).cen(1),mi.var(1).cen,mi.sam(1).scal(1),mi.var(1).scal])>0, %preprocess xnew
    [dd]=nprocess(dd,[mi.sam(1).cen(1),mi.var(1).cen],[mi.sam(1).scal(1),mi.var(1).scal],mo.model.xpreproc.cen,mo.model.xpreproc.scal,1);
end;

for i=Rpold(1)+1:Rp(1),
    dd=mo.prediction.data.data;
    [xpred,fxpred,ypred,fypred] = acpvipredic(squeeze(dd(i,:)),mo.model.bcoeff,mo.model.yfactors{2}{2},mo.model.xfactors{2});
    if sum([mi.sam(1).cen(2),mi.var(1).cen,mi.sam(1).scal(2),mi.var(2).scal])>0, %preprocess y
        [ypred]=nprocess(ypred,[mi.sam(1).cen(2),mi.var(2).cen],[mi.sam(1).scal(2),mi.var(2).scal],mo.model.ypreproc.cen,mo.model.ypreproc.scal,-1);
        [fypred]=nprocess(fypred,[mi.sam(1).cen(2),mi.var(2).cen],[mi.sam(1).scal(2),mi.var(2).scal],mo.model.ypreproc.cen,mo.model.ypreproc.scal,-1);
    end;
    mo.prediction.yfactors{1}(i,:)=fypred;
    mo.prediction.xpred(i,:)=xpred;
    mo.prediction.ypred(i,:)=ypred;
end;
%provisoire 
setappdata(gcbf,'Results',mo);


% actualize the current plot
defaultplot(mi,mo);

return
