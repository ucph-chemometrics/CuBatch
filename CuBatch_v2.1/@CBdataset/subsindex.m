function b = subsindex(a)
% Subscripted index for cbdataset object
% The use of cbdataset objects as indexes is not allowed and this
% function returns an error message.
%   
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk
error('Datasets cannot be used as indexes')
b=[];