function b = char(a)
% char(Label) where Label is a label object converts Label into a char array
% any other information held in the label object will then be lost
%
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk

b = char(a.labels);