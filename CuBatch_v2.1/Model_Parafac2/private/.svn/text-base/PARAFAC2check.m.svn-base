function [ModelIn,ModelOut]= parafac2check(ModelIn,ModelOut);

Guinames

mainfig=findobj('userdata','Cubatch');

ModelIn=getappdata(mainfig, 'Model');
ModelOut=getappdata(mainfig, 'Results');
PlotStr=getappdata(mainfig,'PlotStr');


% sweep other windows
   delete(findobj('userdata','window'));
   
   % verification of ModelOut
PrePr    = struct('cen',[],'scal',[]);

Mod      = struct('bcoeff',[],...      %Regression coefficients
   'core',[],...                       %Tucker, nPLS core array
   'hotelling',[],...                  %Not necessary and to be included in stats, I think
   'iterations',[],...                 %Number of iterations
   'nbfactors',[],...                  %Number of factors
   'stats',[],...
   'xcumpress',[],...                  %Cumulated residual sum of squares for the prediction (calibration) for X
   'xev',[],...                        %Explained variance/variation for X
   'xfactors',{{}},...                 %Model factors for X
   'xpred',[],...                      %Predictions (calibration) for X
   'xpreproc',PrePr,...                %Preprocessing for X
   'xpress',[],...                     %
   'xrmse',[],...                      %Root Mean Squared Error for X
   'ycumpress',[],...                  %Cumulated residual sum of squares for the prediction (calibration) for Y
   'yev',[],...                        %Explained variance/variation for Y
   'yfactors',{{}},...                 %Model factors for X
   'ypred',[],...                      %Predictions (calibration) for Y
   'ypreproc',PrePr,...                %Preprocessing for X
   'ypress',[],...                     %Not in use (remove?)
   'yrmse',[]);                        %Root Mean Squared Error for X


ModelOut.model=Mod;

Pred     = struct('core',[],...                       
   'data',[],...                       %copy of external data, as cbdataset, to preserve labels, scalars etc
   'nbfactors',[],...                  %number of factors used to compute the model
   'stats',[],...                  
   'xcumpress',[],...
   'xev',[],...
   'xfactors',{{}},...                 
   'xpred',[],...
   'xpress',[],...
   'xrmse',[],...
   'yfactors',{{}},...                  
   'ypred',[]);                        
   
ModelOut.prediction=Pred;   

% verification of ModelIn

%    if ischar(mi.valmethod.name)
%       switch mi.valmethod.name    
%       case {'nboo','rboo','none'},
%       otherwise
%          mi.valmethod.name='none';
%       end;
%    else
%       mi.valmethod.name='none'; 
%    end;
%    if ischar(mi.options.algorithm.name)
%       switch mi.options.algorithm.name    
%       case {'svd','Nipals'},
%       otherwise
%          mi.options.algorithm.name='svd';
%       end;
%    else
%       mi.options.algorithm.name='svd'; 
%    end;
   
   % verification de PlotStr
   
if ~ischar(PlotStr.color), %color
    PlotStr.color='r';
end;

end

