function ModelOut = OPA3ApplyModel(ModelOut);
%
% This function allows to apply an OPA3D model to new batch(es)
% It is called from opa3apply.m
%
% Author:   Sébastien GOURVENEC
%           FABI - VUB
%           email: sgourven@vub.ac.be
% Date: 2002

ModelOut.prediction.xpred={{}};

ModelOut.prediction.xpred{1}=ModelOut.prediction.data.data*ModelOut.model.xfactors{2}'*inv(ModelOut.model.xfactors{2}*ModelOut.model.xfactors{2}');

ModelOut.model.xpred={{}};
ModelOut.model.xpred{1}=ModelOut.model.xfactors{1};
ModelOut.model.xpred{2}=ModelOut.model.dataset{1}.data*ModelOut.model.xfactors{2}'*inv(ModelOut.model.xfactors{2}*ModelOut.model.xfactors{2}')