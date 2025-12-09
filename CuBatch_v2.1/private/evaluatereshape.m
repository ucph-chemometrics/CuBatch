function listint=evaluatereshape(mod,N,produ);
%callback du evaluate ds reshape
%mod: inc (increase) or dec (decrease)
listint=0;
if strcmp(mod,'inc'),
    lis='';
    for i=1:N,
        findobj('tag',['tposedit',int2str(i)]);
        get(findobj('tag',['tposedit',int2str(i)]),'string');
        lis=[lis,' ',get(findobj('tag',['tposedit',int2str(i)]),'string')];
    end;
    try listint=eval(['[',lis,']']); 
    catch uiwait(errordlg({'error in filling new sizes:',lasterr}));return;
    end;
    if ~isequal(produ,prod(listint)),
        uiwait(errordlg({'No good decomposition.'}));
        return;
    end;
    if sum(listint==1)>0,
        uiwait(errordlg({'1 is not authorized.'}));
        return;
    end;
    Nnew=length(listint);
    tex=['New data: ',int2str(Nnew),'-way array, ', int2str(listint(1)),' '];
    for j=2:Nnew
        tex=[tex,'x ',int2str(listint(j)),' '];
    end;
    set(findobj('tag','newd'),'string',tex);
    set([findobj('string','OK'),findobj('tag','newd')],'enable','on');
elseif strcmp(mod,'dec'),
    listint=[];
    li{1}=eval(get(findobj('tag',['tpostext1']),'string'));
    j=1;
    for i=2:N,
        if isequal(get(findobj('tag',['tpos',int2str(i)]),'value'),1)&isequal(get(findobj('tag',['tpos',int2str(i-1)]),'value'),1)
            li{j}=[li{j},eval(get(findobj('tag',['tpostext',int2str(i)]),'string'))];
        else
           j=j+1;
           li{j}=[eval(get(findobj('tag',['tpostext',int2str(i)]),'string'))];
        end;
    end;
    Nnew =length(li);
    for j=1:Nnew,
        listint(j)=prod(li{j});
    end;
    tex=['New data: ',int2str(Nnew),'-way array, ', int2str(listint(1)),' '];
    for j=2:Nnew
        tex=[tex,'x ',int2str(listint(j)),' '];
    end;
    set(findobj('tag','newd'),'string',tex);
end;