function b = update(a)
b = a;
%Spaces if not assigned 0 otherwise
c = zeros(size(b.labels{1},1),size(b.markers,2)) + ~any(b.selected{1},2) * [32 * ones(1,size(b.markers,2))];
%Update assignments
for i=1:size(b.selected{1},2)
   c = c + b.selected{1}(:,i) * b.markers(i,:);
end   
%Update
b.labels{1}(:,1:size(b.markers,2)) = c;
e                                    = min([find(b.name{1} == '(') - 2,length(b.name{1})]);
b.name{1}                            = b.name{1}(1:e);
Dims                                 = sum(a.selected{1});
if length(Dims) > 1 & any(Dims)
   b.name{1} = [b.name{1},' (',sprintf('%i',Dims(1)),sprintf(',%g',Dims(2:end)),')'];
elseif length(Dims) == 1 & Dims
   b.name{1} = [b.name{1},' (',sprintf('%i',Dims(1)),')'];
end