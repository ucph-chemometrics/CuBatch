function u = ctag;
% function Tag = ctag;
% 
% Description:
% gets the 'tag' property of the current callback object
% 
% Inputs: 
% None
% 
% 
% Outputs:
% Tag: Insert description
% 
% 
% Called by:
% Several functions handling GUI figures and the related events.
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
% Last modified: 05-Jan-2002 14:32:36
% 
% Contact: Giorgio Tomasi, gt@kvl.dk
% 

u = get(gcbo,'tag');