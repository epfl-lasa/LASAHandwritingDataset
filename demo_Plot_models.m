function demo_Plot_models
% This is a matlab function illustrating 24 human handwriting motions
% recorded from Tablet-PC. These datas can be found in the folder
% 'raw_models'. This library of 2D data were originally used in the
% following paper:
% 
%   S. M. Khansari Zadeh and A. Billard, "Imitation learning of Globally 
%   Stable Non-Linear Point-to-Point Robot Motions using Nonlinear
%   Programming", in Proceeding of the 2010 IEEE/RSJ International
%   Conference on Intelligent Robots and Systems (IROS 2010), Taipei,
%   Taiwan, October 2010 
%
% Please acknowledge the authors in any academic publications
% that have made use of this library.
%
% To get latest upadate of the software please visit
%                          http://lasa.epfl.ch/khansari
%
% Please send your feedbacks or questions to:
%                           mohammad.khansari_at_epfl.ch


%%
names = {'Angle','Bump','CShape','GShape',...
         'JShape','JShape_2','Khamesh','Line',...
         'NShape','PShape','RShape','Saeghe',...
         'Sharpc','Sine','Soft_Sine','Spoon',...
         'Sshape','Trapezoid','WShape','Zshape',...
         'Multi_Models_1','Multi_Models_2','Multi_Models_3','Multi_Models_4'};

fprintf('\n\n\nAvailable Models:\n')
for i=1:6
    for j=1:4
        fprintf('%2u) %-18s',(i-1)*4+j,names{(i-1)*4+j})
    end
    fprintf('\n')
end

n = input('\nType the number of the model you wish to see the resul and press enter: ');
if n<1 || n>24
    disp('Wrong model number!')
    disp('Please try again and type a number between 1-24.')
    return
end
%% preprocessing
load(['recorded_motions/' names{n}],'demos','dt') %loading the model

% plotting the result
figure('name','Results from Simulation','position',[250   500   560   400])
plot_legend; %plotting legend
subplot(1,1,1)
hold on; box on; grid on
for i=1:length(demos)
    plot(demos{i}(1,:),demos{i}(2,:),'r.')
    plot(demos{i}(1,1),demos{i}(2,1),'ok','markersize',5,'linewidth',5)
end
plot(0,0,'k*','markersize',15,'linewidth',3)

xlabel('$x (mm)$','interpreter','latex','fontsize',15);
ylabel('$y (mm)$','interpreter','latex','fontsize',15);
title('demonstrations')
axis tight
ax=get(gca);
axis([ax.XLim(1)-(ax.XLim(2)-ax.XLim(1))/10 ax.XLim(2)+(ax.XLim(2)-ax.XLim(1))/10 ...
      ax.YLim(1)-(ax.YLim(2)-ax.YLim(1))/10 ax.YLim(2)+(ax.YLim(2)-ax.YLim(1))/10]);
set(gca,'position',[0.1300    0.1325    0.7750    0.7150])

function [sl l]=plot_legend
sl=subplot(4,1,1);
hold on
plot(0,0,'k*','markersize',10,'linewidth',2);
plot(0,0,'ok','markersize',3,'linewidth',3)
plot([0 1],[0 1],'r:','linewidth',3);
set(sl,'position',[1.2 0.76 0.1 0.1]);
l = legend('Target','Starting Points','Demonstrations','orientation','horizontal');
set(l,'position',[0.18    0.9318    0.6595    0.0600])