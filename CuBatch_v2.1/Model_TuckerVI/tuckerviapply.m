function [mi,mo] = tuckerviapply(mi,mo,spl);


Guinames
mainfig=findobj('type','figure','userdata','Cubatch');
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
            if ndims(Xt) ~= length(mo.model(RankPos).xfactors)
                errordlg({'The current model cannot be applied to this data set:','the dimensions are not compatible'})
                return
            else 
                DimX = size(Xt);
                Nx=length(DimX);
                %--------MODIFICATION BY CD - 29 08 02
                DimM = size(X{1}.data);
                Np=length(DimM);
                if DimX(2:end) ~= DimM(2:end) & ~(Np==Nx-1 & DimX(2:end) == DimM),
                    %if assouplissement de la contrainte à faire 
                    errordlg({'The current model cannot be applied to this data set:','the dimensions are not compatible'})
                    return
                end
            end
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


% calculate the model
Rp=mo.prediction.data.dims;
Np=length(Rp);
dd=mo.prediction.data.data;
dif=Nx-Np;
for i=Rpold(1)+1:Rp(1),
    ind=repmat({':'},Np,1);
    ind{1}=i;
    [xpred,fxpred,ypred,fypred] = tuckervipredic(squeeze(dd(ind{:})),mo.model.bcoeff,mo.prediction.ycumpress(2:end),mo.model.xfactors(2:end));
    mo.prediction.yfactors{1}(i,:)=fypred;
    mo.prediction.ypred(ind{:})=ypred;
    if mi.valmethod.bootstrap>0,
        for nb=1:mi.valmethod.replicates,
            try
                [xpred,fxpred,ypred,fypred] = tuckervipredic(squeeze(dd(i,:,:)),mo.validation.bcoeff(:,:,nb),mo.prediction.ycumpress(2:end),mo.model.xfactors(2:end));
                %[xpred,fxpred,ypred,fypred] = tuckervipredic(squeeze(dd(i,:,:)),mo.validation.bcoeff(:,:,nb),mo.validation.ycumpress(2:end),mo.model.xfactors(2:end));
                mo.prediction.xfactors{1}(Nf+i,:,nb)=fypred;
                mo.prediction.xpred(Nyp+i,:,:,nb)=ypred;
            catch
                uiwait(errordlg({'Error in the bootstrap prediction of IV-tucker.',lasterr}));
            end;
        end;
    end;
end;
%provisoire 
setappdata(gcbf,'Results',mo);

% actualize the current plot
defaultplot(mi,mo);

% mo.prediction = ApplyModel(PredFun,mo.prediction.data.data,[],mo.model(RankPos),mo.prediction,Options,Constraints);
% mo = OPAApplyModel(mo);

%catch
% errordlg(lasterr)
%end
return
