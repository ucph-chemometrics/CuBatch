function Predictions = PCAPred(X,Model)
a = size(X);
if ndims(X)>2
   X = nshape(X,1);
end
Predictions.xfactors = X * Model.xfactors{2};
Predictions.xpred = Predictions.xfactors*Model.xfactors{2}';
Predictions.xpred = reshape(Predictions.xpred,a);
