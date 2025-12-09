function [xp,fxp]=acpproj(x,L);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% acpproj                                            %
% [xpred,fxpred] = acpproj(x,B,Byvi,Bx);             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% INPUTS
%     x :  p-vector
%     L: loadings of PCA(X)  cell (size Nx-1)
% OUTPUTS
%     xp  projection initial space (slab)
%     fxp projection new space (vector)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Projection for tucker                            %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SUBROUTINE                                        %
%    regression2D                                   %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   01/09/2002   version 1.1                        %
%   Christophe Durville           TOTALFINAELF      %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
mo=getappdata(gcbf,'Results');
mi=getappdata(gcbf,'Model');
% %pretreatment of x
% if mi.sam(1).cen(1),
%    x=x-mo.model(1).xpreproc.cen(1);
% end;
% if mi.sam(1).scal(1)
%    x=x./mo.model(1).xpreproc.scal(1);
% end;
[xp,fxp]=regression2D(x',L);  %weighted

