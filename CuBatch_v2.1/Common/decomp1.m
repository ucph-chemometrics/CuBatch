function index=decomp1(s,R);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% decomp1                                            %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% INPUTS
%   s
%   R  vector
% OUTPUTS
%   index
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   13/12/2001   version 1.0                        %
%   Christophe Durville               TOTALFINAELF  %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


N=length(R);
index(1:N)=0;
M=N;
t=s;
while ~isequal(0,M)
   IJK=1;
   for r=1:M-1
      IJK=IJK*R(r);
   end;
   if ~isequal(mod(t,IJK),0)
      index(M)=floor(t/IJK)+1;
      t=mod(t,IJK);
   else
      index(M)=floor(t/IJK);
      t=IJK;
   end;
   M=M-1;
end;

