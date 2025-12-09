function a = charwidth
% function width = charwidth;
% 
% Description:
% gets the width (in pixels) for one character in the listbox. 
% It reads the 'CVCharWidth' application-defined data of 'root' saved by Cubatch.m
% 
% Inputs: 
% None
% 
% 
% Outputs:
% width: width of one character (in pixels) for listboxes.
% 
% Called by:
% SelectSamples,SelectVariables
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
% Last modified: 18-Oct-2001 03:08:02
% 
% Contact: Giorgio Tomasi, gt@kvl.dk
% 
a = getappdata(0,'CVCharWidth');
