function ModelOut = OPAApplyModel(ModelOut);

ModelOut.prediction.xpred={{}};

ModelOut.prediction.xpred{1}=ModelOut.prediction.data.data*ModelOut.model.xfactors{2}'*inv(ModelOut.model.xfactors{2}*ModelOut.model.xfactors{2}');

ModelOut.model.xpred={{}};
ModelOut.model.xpred{1}=ModelOut.model.xfactors{1};
ModelOut.model.xpred{2}=ModelOut.data.dataset{1}.data*ModelOut.model.xfactors{2}'*inv(ModelOut.model.xfactors{2}*ModelOut.model.xfactors{2}')