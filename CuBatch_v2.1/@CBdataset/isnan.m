function b=isnan(r)
% Returns a double array of the same dimension of the cbdataset object
% having 1 where the corresponding cbdataset element is not a number
%
% Author: Giorgio Tomasi
%          Royal Agricolture University, MLI, LMT
%          1958 Frederiksberg C
%          Danmark
%          email: gt@kvl.dk

b=isnan(r.data);