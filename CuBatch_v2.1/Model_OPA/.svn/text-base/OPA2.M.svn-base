%
%   ############################################################
%    Function called from opa.m & opa1.m
%
%    function opa2(x,y,obj,iobj,objsel,opt,pursp)
%
%    Author: Paqui Cuesta
%    Address: ChemoAC, V.U.B. , Laarbeeklaan 103,
%             B-1090  Brussel  Belgium
%    Date: 4.12.95
%    
%	  Modified by Sébastien Gourvénec to fit to the software
%	  designed in the frame of the NWAYQUAL Project
%	  Date: 25.07.02
%
%   ############################################################
%

function opa2(x,y,obj,iobj,objsel,opt,pursp)

global ModelOut ModelIn

n=length(obj);
x=x';
y=y';
%
if opt==1
  if pursp==1
    string1='Dissimilarity Plot';
    string2='Corrected standard deviation chromatogram';
    xlabel1='Time';
  elseif pursp==2
    string1='Dissimilarity Plot';
    string2='Corrected standard deviation spectrum';
    xlabel1='Wavelength';
  end
  ylabel1='Dissimilarity';
  linetype='-g';
elseif opt==2 
  if pursp==1  
    xlabel1='Time';
    string1='Mean chromatogram';
    string2='Standard deviation chromatogram';
  elseif pursp==2
    string1='Mean chromatogram';
    string2='Standard deviation chromatogram';
    xlabel1='Wavelength';
  end
  ylabel1='Absorbance';
  linetype='-b';
end
%
plot(obj,x,linetype,obj(iobj),x(iobj),'x',[obj(iobj) obj(iobj)],[0 1.1*max(x)],obj(objsel),x(objsel),'o')
xlabel(xlabel1)
ylabel(ylabel1)
title(string1)
text(obj(iobj),1.03*x(iobj),int2str(obj(iobj)))
mini=min(x);
