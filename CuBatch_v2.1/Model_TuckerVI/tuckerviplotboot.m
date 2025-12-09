function mo=tuckerviplotboot(Ac,Abc,mi,mo,spl,c,iii,nommode);
A=Ac{iii};
switch spl.plotdims
case 2,  %2D plots
   coul=couleur(c{2}.dims(spl.nummode));
   spl.plotdims=2;
   %plot(A(:,spl.factors(1)),A(:,spl.factors(2)),'tag','plo','parent',h);
   hold on;
   if isequal(spl.nummode,1),
      m(1:c{2}.dims(1))=0;
      for i=1:mi.valmethod.replicates,
         uu=mo.validation.segments(:,i);
         Ab=Abc{iii}(:,:,i);
         for v=1:mi.nbfactors.min, % changement de signe du mode 1
            if Ab(:,v)'*A(uu,v)<0
               Ab(:,v)=-Ab(:,v);
            end
         end;
         for j=1:c{2}.dims(1),  %on elimine les points redondants 
            rr=uu(j);
            if j>1 & mean(uu(j)==uu(1:j-1))>0
            else
               m(rr)=m(rr)+1;
               Abstock{uu(j)}(m(rr),:)=Ab(j,:);
            end;
         end;
      end;
      for jj=1:c{2}.dims(1),   %traçage des enveloppes convexes
         Abech=Abstock{jj}(:,:);
         tai=size(Abech);
         if tai(1)>2,
            k=convhull(Abech(:,spl.factors(1)),Abech(:,spl.factors(2)));
            aire{1}(jj)=polyarea(Abech(:,spl.factors(1)),Abech(:,spl.factors(2)));
            fill(Abech(k,spl.factors(1)),Abech(k,spl.factors(2)),coul(jj,:),'tag','plo');
            hold on;
         end;
         if spl.format(1)==1,
            text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),int2str(jj),'color',1-coul(jj,:),'fontsize',7,'tag','plo2');
         elseif spl.format(1)==2,
            text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),c{2}.labels{spl.nummode}(jj),'color',1-coul(jj,:),'fontsize',7,'tag','plo2');
         elseif spl.format(1)==3,
            text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),spl.marker,'color',1-coul(jj,:),'fontsize',7,'tag','plo2'); 
         end;
      end;
      if ~isempty(mo.prediction.xfactors) & spl.nummode==1 & length(spl.nummode)==1 & strcmp(nommode{iii},'IV-Tucker(Y)'),%prediction
          aaa=size(mo.prediction.xfactors{1},1);
          pr=mo.prediction.xfactors{1};
          for i=1:aaa,
            env=convhull(pr(i,spl.factors(1),:),pr(i,spl.factors(2),:));
            fill(squeeze(pr(i,spl.factors(1),env)),squeeze(pr(i,spl.factors(2),env)),[0.7 0.7 0.7]);
            plot(squeeze(pr(i,spl.factors(1),:)),squeeze(pr(i,spl.factors(2),:)),'k.')
          end;
          plot(mo.prediction.yfactors{1}(:,spl.factors(1)),mo.prediction.yfactors{1}(:,spl.factors(2)),'tag','proj');
      end;
   elseif  spl.nummode>1,  %Modes 2 & 3
      if spl.format(2)==2,   %discrete
         for i=1:mi.valmethod.replicates,
            Ab=Abc{iii}(:,:,i);
            Abstock(i,:,:)=Ab(:,:);	
         end;
         for jj=1:c{2}.dims(spl.nummode),   %tracage des enveloppes convexes
            Abech=squeeze(Abstock(:,jj,:));
            tai=size(Abech);
            if tai(1)>2
               k=convhull(Abech(:,spl.factors(1)),Abech(:,spl.factors(2)));
               aire{2}(jj)=polyarea(Abech(:,spl.factors(1)),Abech(:,spl.factors(2)));
               fill(Abech(k,spl.factors(1)),Abech(k,spl.factors(2)),coul(jj,:),'tag','plo2');
               hold on;
            end;
            if spl.format(1)==1,
               text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),int2str(jj),'color',1-coul(jj,:),'fontsize',7,'tag','plo2');
            elseif spl.format(1)==2,
               text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),c{2}.labels{spl.nummode}(jj),'color',1-coul(jj,:),'fontsize',7,'tag','plo2');
            elseif spl.format(1)==3,
               text(A(jj,spl.factors(1)),A(jj,spl.factors(2)),spl.marker,'color',1-coul(jj,:),'fontsize',7,'tag','plo2');                        
            end;
         end;
      elseif spl.format(2)==1,  %continuous
         for i=1:mi.valmethod.replicates,
            Ab=Abc{iii}(:,:,i);
            plot(Ab(:,spl.factors(1)),Ab(:,spl.factors(2)),'b');
            hold on;
         end;
         hold off;
      end;
   end;
case 1  %1D plot
   plot(A(:,spl.factors(1)),'tag','plo');
   hold on;
   if isequal(spl.nummode,1),
      for i=1:mi.valmethod.replicates,
         uu=mo.validation.segments(:,i);
         Ab=Abc{iii}(:,:,i);
         if Ab(:,spl.factors(1))'*mo.model.xfactors{spl.nummode}(uu,spl.factors(1))<0
            Ab(:,spl.factors(1))=-Ab(:,spl.factors(1));
         end;
         plot(uu,Ab(:,spl.factors(1)),'+b','tag','plo2');
      end;
   elseif spl.nummode>1,
      for i=1:mi.valmethod.replicates,
         Ab=Abc{iii}(:,:,i);                      
         plot(Ab(:,spl.factors(1)),'+b','tag','plo2');
      end;
   end;
   plot(A(:,spl.factors(1)),'tag','plo');
   set(findobj('tag','plo'),'color',spl.color);
   if spl.format(1)==3,
      set(findobj('tag','plo'),'marker',spl.marker);
   else
      set(findobj('tag','plo'),'marker','none');
      if spl.format(1)==2,
         for jj=1:c{2}.dims(spl.nummode),
            text(jj,A(jj,spl.factors(1)),c{2}.labels{spl.nummode}(jj),'color',spl.color,'fontsize',7,'tag','plo2');
         end;
      end;
   end;
end;
% mettre 