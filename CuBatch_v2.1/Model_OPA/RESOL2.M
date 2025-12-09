%
%   ############################################################
%    Function called from resol.m
%
%    function resol2
%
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

function resol2

global ModelOut ModelIn

global x0 model obj lmax stand tcte nsys

if model == 1,par=[lmax;stand];end
if model == 2 | model == 3;par=[lmax;stand;tcte];end

[nrow,ncomp]=size(x0);

if model <= 2,x0=x0./(ones(nrow,1)*sum(abs(x0)));end
if model == 3,x0=x0./(ones(nrow,1)*max(x0));end

for ij=1:ncomp
  y(:,ij)=fit_fun(obj,par(:,ij),model);
end

