function Model_Parameters = PCAFit(X,F,varargin)
X = nshape(X,1);
[U,S,V] = svd(X);
Model_Parameters.nbfactors = F;
[Model_Parameters.xfactors{1:2}] = deal(U(:,1:F)*S(1:F,1:F),V(:,1:F));

