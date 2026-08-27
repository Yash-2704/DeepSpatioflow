
%% - Setup -------------------------------------------------------------- %

% Clear workspace
clear; clc;

%Reynolds number: choose 600, 980, 1370, 1780, or 2220
Re = 1370;

% Root directory where data is stored
DIR = strcat(num2str(Re),"/");


%% -- Parameters -------------------------------------------------------- %

% Read parameters file
Rex = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_parameters.h5']),'/Rex');       % Reynolds number based on distance from flat plate LE
dt = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_parameters.h5']),'/dt');         % Time step between snapshots
delta = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_parameters.h5']),'/delta');   % 99% Boundary layer thickness


%% -- Grid -------------------------------------------------------------- %

% Read grid
x = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_grid.h5']),'/x');
y = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_grid.h5']),'/y');


%% -- Mean flow --------------------------------------------------------- %

% Read mean flow data
ux_mean = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_mean.h5']),'/ux');
uy_mean = h5read(fullfile(DIR,['BLexp_Re',num2str(Re),'_mean.h5']),'/uy');

% Plot mean streamwise velocity
figure;
[~,hc] = contourf(x,y,ux_mean.',linspace(0,max(max(ux_mean)),30)); 
set(hc,'LineStyle','none');
clim([0,max(max(ux_mean))]);
colorbar;
axis image;
title('Mean streamwise velocity','Interpreter','Latex');
xlabel('$x/\delta$','Interpreter','Latex');
ylabel('$y/\delta$','Interpreter','Latex');


%% -- 2D snapshots ------------------------------------------------------- %

% Create filename
filename_2D = fullfile(DIR,['BLexp_Re',num2str(Re),'.h5']);

% Read 2D snapshots
ux = h5read(filename_2D,'/ux');
uy = h5read(filename_2D,'/uy');


%% -- Plot data at 1 time instant ----------------------------------------- %

figure

% Specify snapshot
jt = 500; 

% Plot instantaneous streamwise velocity
[~,hc] = contourf(x,y,squeeze(ux(:,:,jt)).'/max(max(ux_mean)),linspace(0,1,80)); 
set(hc,'LineStyle','none');
clim([0,1])
h=colorbar;
axis image;
xlabel('$x/\delta$','Interpreter','Latex');
ylabel('$y/\delta$','Interpreter','Latex');
ylabel(h,'$U/U_\infty$','Interpreter','Latex');
set(h,'fontSize',12)
set(findall(gcf,'type','axes'),'fontsize',12)
set(findall(gcf,'type','text'),'fontSize',12)
set(h,'TickLabelInterpreter','latex')
set(gca,'TickLabelInterpreter','latex')
axis([0,4,0,1.1])


