function a = length(b)
% length(Label) return the number of labels in the label object
%
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk

a  = max([length(b.scalars),length(b.labels)]);