function [ModelIn,ModelOut]=opaseb(ModelIn,ModelOut);

warning off

global ModelIn ModelOut

GuiNames

X=getappdata(findobj('type','figure','userdata','Cubatch'),'X');

PlotStr=getappdata(findobj('type','figure','userdata','Cubatch'),'PlotStr');

ModelOut.data.dataset=X;

[ModelIn,ModelOut,PlotStr]= OPAcheck(ModelIn,ModelOut,PlotStr);

[ModelOut.model.xfactors{1}, ModelOut.model.xfactors{2},ModelOut.info.direction,ModelOut.info.objsel] = opa(ModelOut.data.dataset{1}.data);

warning on