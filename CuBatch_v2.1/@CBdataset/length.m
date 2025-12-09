function len = length(r)
% It returns max(size(X)) when X is a cbdataset object
%
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk


if ~isempty(r)
   len = max(size(r));
else
   len = 0;
end