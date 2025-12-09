function tuckerviqual;

mainfig=findobj('type','figure','userdata','Cubatch');

g=getappdata(mainfig,'X');
Y=g{2}.data;
E=Y-Ypred;



sse=sum(E(:).^2);
ssy=sum(Y(:).^2);
dd=100-100*sse/ssy;