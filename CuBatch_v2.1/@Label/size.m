function a = size(b,c)
%  size(Label) return a 2 x 1 row vector with the dimensions of the label object
%  the first number is the number of labels while the second is always equal to one
%  the same applies to the syntax size(Label,n).
%
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk
if nargin == 1
   a = [length(b),1];
else
   if c == 1
      a = length(b);
   else
      a = 1;
   end
end
