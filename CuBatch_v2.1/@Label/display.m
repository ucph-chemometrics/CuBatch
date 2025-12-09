function display(a)
% Display a label object
%
%   Author: Giorgio Tomasi
%       Royal Agricolture University, MLI, LMT
%       1958 Frederiksberg C
%       Danmark
%       email: gt@kvl.dk

disp(' ')
disp(['Name      : ',a.name])
disp(['Meas. unit: ',a.measun])
disp(['Def. label: ',a.deflab])
disp([['Axis label: ';ones(length(a.axislabels)-1,12)*' '],char(a.axislabels)])
disp([['Labels    : ';ones(length(a.labels)-1,12)*' '],char(a.labels)])
disp(' ')
