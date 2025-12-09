function i = cval
% function Value = cval;
% 
% Description:
% gets the 'value' property of the current callback object
% 
% Inputs: 
% None
% 
% 
% Outputs:
% Value: 'value' of the current callback object.
% 
% 
% Called by:
% various functions handling GUI figures and the related events
% 
% Subroutines:
% Internal: None
% External: None
% 
% 
% Author: 
% Giorgio Tomasi 
% Royal Agricultural and Veterinary University 
% MLI, LMT, Chemometrics group 
% Rolighedsvej 30 
% DK-1958 Frederiksberg C 
% Danmark 
% 
% Last modified: 05-Jan-2002 14:33:22
% 
% Contact: Giorgio Tomasi, gt@kvl.dk
% 
i = get(gcbo,'value');