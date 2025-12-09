function [PxY,B]=regression2D(Y,X);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% regression2D                                       %
% [PxY,B]=regression2D(Y,X,k);                       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% INPUTS
%     Y  tensor which will be projected onto X.
%     X  tensor on to X will be projected
% OUTPUTS
%     PxY  
%     B    Regression Coefficient
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  multi-regression with 2 matrices                  %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   25/05/2002   version 1.2                         %
%   Christophe Durville           TOTALFINAELF       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
B=pinv(X)*Y;
PxY=X*B;