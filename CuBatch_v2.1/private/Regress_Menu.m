% Description:
% Batch file generating the submenus of the "Regression" menu. Each
% menu's handle must be saved in an appropriate field of the GlHan structure defined in the main file.
% tag', which is then to be included in the Available_Models variable defined by Av_Models
% 
% Inputs: 
% None
% 
% 
% Outputs:
% None
% 
% 
% Called by:
% CuBatch
% 
% Subroutines:
% Internal: None
% External: None
% 
% Author: 
% Giorgio Tomasi 
% Royal Agricultural and Veterinary University 
% MLI, LMT, Chemometrics group 
% Rolighedsvej 30 
% DK-1958 Frederiksberg C 
% Danmark 
% 
% Last modified: 11-Oct-2002 20:59:42
% 
% Contact: Giorgio Tomasi, gt@kvl.dk 
%

GlHan.npls = uimenu(GlHan.regress,la,'&nPLS',        cb,cbf,tg,'nPLS');
GlHan.pls  = uimenu(GlHan.regress,la,'P&LS',         cb,cbf,tg,'PLS');
GlHan.regpca  = uimenu(GlHan.regress,la,'&IV PCA',   cb,cbf,tg,'PCA-IV',sep{:});
GlHan.regtuck = uimenu(GlHan.regress,la,'I&V Tucker',cb,cbf,tg,'Tucker-IV');