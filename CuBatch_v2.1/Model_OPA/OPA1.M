%
%   ############################################################
%    Function called from opa.m
%
%    function opa1
%
%    Author: Paqui Cuesta
%    Address: ChemoAC, V.U.B. , Laarbeeklaan 103,
%             B-1090  Brussel  Belgium
%    Date: 4.12.95
%    
%	  Modified by Sébastien Gourvénec to fit to the software
%	  designed in the frame of the NWAYQUAL Project
%	  Date: 25.07.02
%
%   ############################################################

function opa1

global ModelOut ModelIn

global da1 objsel base weight stds2 stds iobj obj pursp
[nrow,ncol]=size(da1);

% Calculation of the weight
if isempty(objsel),objmat=base;else;objmat=da1(objsel,:);end
objmat=objmat./(sqrt(diag(objmat*objmat'))*ones(1,ncol));

for ij=1:nrow
  matrix=[da1(ij,:);objmat];
  weight(ij,1)=det(matrix*matrix'); 
end

stds2=weight.*stds;
[i,iobj]=max(weight);

opa2(weight,stds2,obj,iobj,objsel,1,pursp)
