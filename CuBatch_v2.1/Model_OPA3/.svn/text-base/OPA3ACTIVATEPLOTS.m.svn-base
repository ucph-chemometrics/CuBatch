function [ModelIn,ModelOut]=opa3activateplots(ModelIn,ModelOut,X)
%
% This function activates the plot menu for OPA3D
%
% Author:   Sébastien GOURVENEC
%           FABI - VUB
%           email: sgourven@vub.ac.be
% Date: 2002


guinames

if isempty(ModelOut.prediction.data)
    
    %construction of the Resultsuimenu 
    h0=findobj('tag','res');
    delete(allchild(h0))
    set(h0,'enable','on');
    
    X=getappdata(findobj('type','figure','userdata','Cubatch'),'X');
    X=X{1}.data;
    N=ndims(X);
    
    wpi=cell(1:N);
    
    N=ndims(X);
    
    if isa(ModelIn.data.initialinput,'cbdataset')
        ModelIn.data.initialinput=ModelIn.data.initialinput.data;
    end
    
    [aseb,bseb]=size(ModelIn.data.initialinput);
    ModelIn.nbfactors.min=aseb;
    
    for i=1:N,
        wpi{i}=['PlotStr.nummode=',int2str(i),';'];
        nom=['Mode ',int2str(i)];
        h1 = uimenu('Parent',h0, ...
            'Label',nom);
        for j=1:1,
            wp1='PlotStr=getappdata(gcbf,''PlotStr'');';
            wp2=['PlotStr.plotdims=',int2str(j),';'];
            wp3='setappdata(gcbf,''PlotStr'',PlotStr);';
            wp4=['opa3splot(''gra'',getappdata(gcbf,''PlotStr''),getappdata(gcbf,''Model''),getappdata(gcbf,''Results''));'];
            nom=[int2str(j),'-D plots'];
            tg=['plotd',int2str(j),int2str(i)];
            h2 = uimenu('Parent',h1,'Callback',[wp1,wpi{i},wp2,wp3,wp4],'Label',nom,'Tag',tg);
        end;
        if ModelIn.nbfactors.min<3,
            set(findobj('tag',['plotd3',int2str(i)]),'enable','off');
            if ModelIn.nbfactors.min<2,
                set(findobj('tag',['plotd2',int2str(i)]),'enable','off');
                if ModelIn.nbfactors.min<1,
                    set(findobj('tag',['plotd1',int2str(i)]),'enable','off');
                end;
            end;
        end;
        
    end;
    h1 = uimenu('Parent',h0,'tag','mm','Label','Mixed modes',dis{:});
    wpi=cell(N,N);
    for i=1:N,
        for j=i+1:N,
            nom=['Modes ',int2str(i),'*',int2str(j)];
            h2 = uimenu('Parent',h1,'Label',nom);
            wpi{i,j}=['global ModelIn ModelOut;PlotStr.nummode=[',int2str(i),',',int2str(j),'];'];
            for k=1:3,
                wp1='global ModelIn ModelOut;PlotStr=getappdata(gcbf,''PlotStr'');';
                wp2=['global ModelIn ModelOut;PlotStr.plotdims=',int2str(k),';'];
                wp3='global ModelIn ModelOut;setappdata(gcbf,''PlotStr'',PlotStr);';
                wp4=['global ModelIn ModelOut;opa3splot(''gra'',getappdata(gcbf,''PlotStr''),getappdata(gcbf,''Model''),getappdata(gcbf,''Results''));'];
                nom=[int2str(k),'-D plots'];
                tg=['plotd',int2str(k),int2str(i),int2str(j)];
                h3 = uimenu('Parent',h2,'Callback',[wp1,wpi{i,j},wp2,wp3,wp4],'Label',nom,'Tag',tg);
            end;
        end;
    end;
    
    if min(ModelIn.nbfactors.min)<1,
        set(findobj('tag','mm'),'enable','off');
    end;
    h1 = uimenu('Parent',h0, ...
        'Label','Mean Spectrum', ...
        'separator','on',...
        'callback','global ModelIn ModelOut;opa3splot(''mea'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''));',...
        'Tag','means');
    h1 = uimenu('Parent',h0, ...
        'Label','Explained Variation', ...
        'separator','on',...
        'callback','global ModelIn ModelOut;opa3splot(''exv'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''));',...
        'Tag','ExpVar');
    set(findobj('tag','ExpVar'),'enable','off');
    h1 = uimenu('Parent',h0, ...
        'Label','Model', ...
        'separator','on',...
        'callback','global ModelIn ModelOut;opa3splot(''xmo'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''));',...
        'Tag','mod');
    h1 = uimenu('Parent',h0, ...
        'Label','Residuals', ...
        'separator','on',...
        'enable','on',...
        'Tag','resi');
    h2 = uimenu('Parent',h1, ...
        'Label','For individual samples', ...
        'enable','on',...
        'callback','global ModelIn ModelOut;opa3splot(''res'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''X''));',...
        'Tag','resiind');
    h2 = uimenu('Parent',h1, ...
        'Label','For all samples', ...
        'separator','on',...
        'enable','on',...
        'callback','global ModelIn ModelOut;opa3splot(''all'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''X''));',...
        'Tag','allresi');
    
    
    
    set(ModelIn.xpointer,'waitstatus','close');  
    return 
    %--------------------------------------
    
else
    
    %construction of the Resultsuimenu 
    h0=findobj('tag','res');
    delete(allchild(h0))
    set(h0,'enable','on');
    N=ndims(ModelOut.data.dataset);
    wpi=cell(1:N);
    N=ndims(X);
    %for i=1:N,
    for i=1
        wpi{i}=['PlotStr.nummode=',int2str(i),';'];
        nom=['Mode ',int2str(i)];
        h1 = uimenu('Parent',h0, ...
            'Label',nom);
        for j=1:2, %%%%% 2-D plots only for projection after OPA 3D
            wp1='PlotStr=getappdata(gcbf,''PlotStr'');';
            wp2=['PlotStr.plotdims=',int2str(j),';'];
            wp3='setappdata(gcbf,''PlotStr'',PlotStr);';
            wp4=['opa3splot(''gra'',getappdata(gcbf,''PlotStr''),getappdata(gcbf,''ModelIn''),getappdata(gcbf,''ModelOut''));'];
            if j==1;
                nom=['1D-Predicted concentration profiles'];
            end
            if j==2;
                nom=['2D-Comparison with batch from model'];
            end
            %nom=[int2str(j),'-D plots'];
            tg=['plotd',int2str(j),int2str(i)];
            h2 = uimenu('Parent',h1,'Callback',[wp1,wpi{i},wp2,wp3,wp4],'Label',nom,'Tag',tg);
        end;
    end
    
    for i=2
        wpi{i}=['PlotStr.nummode=',int2str(i),';'];
        nom=['Mode ',int2str(i)];
        h1 = uimenu('Parent',h0, ...
            'Label',nom);
        for j=1, %%%%% 1-D plots only for projection after OPA 3D
            wp1='PlotStr=getappdata(gcbf,''PlotStr'');';
            wp2=['PlotStr.plotdims=',int2str(j),';'];
            wp3='setappdata(gcbf,''PlotStr'',PlotStr);';
            wp4=['opa3splot(''gra'',getappdata(gcbf,''PlotStr''),getappdata(gcbf,''ModelIn''),getappdata(gcbf,''ModelOut''));'];
            nom=['1D-Pure spectra from model'];
            %nom=[int2str(j),'-D plots'];
            tg=['plotd',int2str(j),int2str(i)];
            h2 = uimenu('Parent',h1,'Callback',[wp1,wpi{i},wp2,wp3,wp4],'Label',nom,'Tag',tg);
        end;
    end
    
    
    ModelIn.nbfactors.min(1)=size(ModelOut.model.xfactors{2},1);
    
    if ModelIn.nbfactors.min<3, 
        set(findobj('tag',['plotd3',int2str(i)]),'enable','off');
        if ModelIn.nbfactors.min<2,
            set(findobj('tag',['plotd2',int2str(i)]),'enable','off');
            if ModelIn.nbfactors.min<1,
                set(findobj('tag',['plotd1',int2str(i)]),'enable','off');
            end;
        end;
    end;
end;


h1 = uimenu('Parent',h0,'tag','mm','Label','Mixed modes',dis{:});

h1 = uimenu('Parent',h0, ...
    'Label','Mean Spectrum', ...
    'separator','on',...
    'callback','global ModelIn ModelOut;opa3splot(''mea'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''ModelIn''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''ModelOut''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''X''));',...
    'Tag','means');
h1 = uimenu('Parent',h0, ...
    'Label','Explained Variation', ...
    'enable','off',...
    'separator','on',...
    'callback','global ModelIn ModelOut;opa3splot(''exv'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''));',...
    'Tag','Exp Var');
h1 = uimenu('Parent',h0, ...
    'Label','Model', ...
    'separator','on',...
    'callback','global ModelIn ModelOut;opa3splot(''xmo'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''));',...
    'Tag','mod');
h1 = uimenu('Parent',h0, ...
    'Label','Residuals', ...
    'separator','on',...
    'enable','on',...
    'Tag','resi');
h2 = uimenu('Parent',h1, ...
    'Label','For individual samples', ...
    'enable','on',...
    'callback','global ModelIn ModelOut;opa3splot(''res'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''X''));',...
    'Tag','resiind');
h2 = uimenu('Parent',h1, ...
    'Label','For all samples', ...
    'separator','on',...
    'enable','on',...
    'callback','global ModelIn ModelOut;opa3splot(''all'',[],getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Model''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Results''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''Content''),getappdata(findobj(''type'',''figure'',''userdata'',''Cubatch''),''X''));',...
    'Tag','allresi');

set(ModelIn.xpointer,'waitstatus','close');  
return

end
