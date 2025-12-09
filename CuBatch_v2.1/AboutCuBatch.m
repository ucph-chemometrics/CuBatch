function AboutCubatch
guinames
CreateStruct.WindowStyle='non-modal';
CreateStruct.Interpreter='tex';
MSG = {''
   ''
   ['           \bf\fontsize{10}{',vers,'}']
   ''
   '\rm\fontsize{8}This toolbox is the fruit of the '
   'N-way Qual European project (2000-2002).'
   ''
   'To use CuBatch:'
   'Minimal required versions are:'
   '    + for Matlab: 5.3'
   '    + for Microsoft Windows: 95'
   'Optimal versions are:'
   '    + for Matlab: 6.5'
   '    + for Microsoft Windows: XP'
   ''
   [na,' uses the N-Way 2.01 toolbox of']
   'Rasmus Bro and Claus Andersson:'
   'http://www.models.kvl.dk/source/nwaytoolbox/'
   ''
   'v2.1 - release including several minor changes and fixes for Matlab 7.12 (R2011a)'
   ''
   ['It has been modifiied last time the ',lastrev,'.']
   ''  
   '----------------------------------------------------------'
   ['You are running on Matlab ',version,'.']
   '\rm\fontsize{8}For any questions or bugs, please contact:'
   ''
   'Christophe Durville'
   '\itE-mail: \rmcdurpp@ifrance.com'
   ''
   'Sebastien Gourvenec'
   '\itE-mail: \rmsebastien.gourvenec@vub.ac.be'
   ''
   'Giorgio Tomasi'
   '\itE-mail: \rmgt@kvl.dk'
	''};
data=imread('cubedali.jpg');
uiwait(msgbox(MSG,['About ',na,'...'],'custom',data,colormap,CreateStruct));
return
