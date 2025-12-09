function setcvdata(MainFig,varargin)
if ~all(ishandle(MainFig(:)))
   return
end
for i = 1:length(MainFig(:))
   for j = 1:2:length(varargin);
      setappdata(MainFig(i),varargin{j},varargin{j+1});
   end
end