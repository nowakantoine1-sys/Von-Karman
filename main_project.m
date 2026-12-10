clear; 
close all;
clc;

%Question 1
Nx = 400;
Ny = 100;

my = (Ny/2 + 3);
mx = (Nx/5 + 1);
[X,Y] = meshgrid(1:Nx, 1:Ny);

%Question 2
ex = [0;1;0;-1;0;1;-1;-1;1];
ey = [0;0;1;0;-1;1;1;-1;-1];


%Question 3 on choisit 9 talbeaux 

%f1=zeros(Ny,Nx);
%f2=zeros(Ny,Nx);
%f3=zeros(Ny,Nx);
%f4=zeros(Ny,Nx);
%f5=zeros(Ny,Nx);
%f6=zeros(Ny,Nx);
%f7=zeros(Ny,Nx);
%f8=zeros(Ny,Nx);
%f9=zeros(Ny,Nx);

rho = ones(Ny, Nx);

%question 4
umax = 0.1;
uy = zeros(Ny, Nx);
ux = 4 * umax * ((Y - 1.5*ones(Ny, Nx)) .* (Ny*ones(Ny, Nx) - 2*ones(Ny, Nx) - (Y - 1.5*ones(Ny,Nx)))) / ((Ny - 2)^2);

%Question 5
tmax = 800;
nu = 0.02;
tau = (3 * nu) + 0.5;
w = [4/9 1/9 1/9 1/9 1/9 1/36 1/36 1/36 1/36];

%Question 8
[f1, f2, f3, f4, f5, f6, f7, f8, f9] = f_eq(rho, ux, uy, ex, ey, w);

rho0 = ro(f1, f2, f3, f4, f5, f6, f7, f8, f9);
[ux0, uy0] = u(f1, f2, f3, f4, f5, f6, f7, f8, f9, ex, ey);

%Question 12
obstacle = zeros(Ny, Nx);
obstacle(1, :) = 1;                              
obstacle(Ny, :) = 1;
%{
%cercle simple 
centreX = Nx/2;
centreY = Ny/2;
R = Ny/5 + 1;

for i = 1:Ny
    for j = 1:Nx
        if (j - centreX)^2 + (i - centreY)^2 <= R^2
            obstacle(i, j) = 1;
        end
    end
end
figure('Position', [100, 100, 800, 600]);
video = VideoWriter('Resultat_cercle simple.avi');
video.FrameRate = 24;
open(video);
%}


%{
%barre  
obstacle(round(Ny/2 - Ny/5) : round(Ny/2 + Ny/5), round(Nx/5)) = 1;


figure('Position', [100, 100, 800, 600]);
video = VideoWriter('Resultat_barre.avi');
video.FrameRate = 24;
open(video);
%}



%Obstacle grappe de raisin 

R = round(Ny/14);
ecart = round(3*R);
centres = [mx - ecart, my - round(ecart*0.9); mx, my - round(ecart*0.9); mx + ecart, my - round(ecart*0.9); mx - ecart/2, my; mx + ecart/2, my; mx, my + round(ecart*0.9); ];

obstacle(1,:) = 1;
obstacle(Ny,:) = 1;

for k = 1:6
    cx = round(centres(k,1));
    cy = round(centres(k,2));
    obstacle = obstacle + double(((X-cx).^2 + (Y-cy).^2) <= R^2);
end
obstacle = min(obstacle, 1);

figure('Position', [100, 100, 800, 600]);
video = VideoWriter('Resultat_raisin.avi');
video.FrameRate = 24;
open(video);


t = 1;
while t < tmax

    rho = ro(f1, f2, f3, f4, f5, f6, f7, f8, f9);
    [ux, uy] = u(f1, f2, f3, f4, f5, f6, f7, f8, f9, ex, ey);
    
    uy(:,1) = zeros(Ny, 1);
    ux(:,1) = 4 * umax * ((Y(:,1) - 1.5) .* (Ny - 2 - (Y(:,1) - 1.5))) / ((Ny - 2)^2);
    rho(:,1)= (f1(:,1) + f3(:,1) + f5(:,1) + 2*(f4(:,1) + f7(:,1) + f8(:,1))) ./ (1 - ux(:,1));

    rho(:,Nx) = ones(Ny,1);
    uy(:,Nx) = zeros(Ny, 1);
    ux(:,Nx) = -1 + (f1(:,Nx) + f3(:,Nx) + f5(:,Nx) + 2*(f2(:,Nx) + f6(:,Nx) + f9(:,Nx))) ./ rho(:,Nx);


    f2(:,1) = f4(:,1) + (2/3)*rho(:,1).*ux(:,1);
    f6(:,1) = f8(:,1) + (f5(:,1) - f3(:,1))/2 + (1/2)*rho(:,1).*uy(:,1) + (1/6)*rho(:,1).*ux(:,1);
    f9(:,1) = f7(:,1) + (f3(:,1) - f5(:,1))/2 - (1/2)*rho(:,1).*uy(:,1) + (1/6)*rho(:,1).*ux(:,1);

    f4(:,Nx) = f2(:,Nx) - (2/3)*rho(:,Nx).*ux(:,Nx);
    f8(:,Nx) = f6(:,Nx) + (f3(:,Nx) - f5(:,Nx))/2 - (1/2)*rho(:,Nx).*uy(:,Nx) - (1/6)*rho(:,Nx).*ux(:,Nx);
    f7(:,Nx) = f9(:,Nx) + (f5(:,Nx) - f3(:,Nx))/2 + (1/2)*rho(:,Nx).*uy(:,Nx) - (1/6)*rho(:,Nx).*ux(:,Nx);

 

    [feq1, feq2, feq3, feq4, feq5, feq6, feq7, feq8, feq9] = f_eq(rho, ux, uy, ex, ey, w);
    
    [f1, f2, f3, f4, f5, f6, f7, f8, f9] = collision(tau, f1, f2, f3, f4, f5, f6, f7, f8, f9, obstacle, feq1, feq2, feq3, feq4, feq5, feq6, feq7, feq8, feq9);
   
    [f1, f2, f3, f4, f5, f6, f7, f8, f9] = propagation(f1, f2, f3, f4, f5, f6, f7, f8, f9, Ny, Nx);
    
    

    [ux, uy] = u(f1, f2, f3, f4, f5, f6, f7, f8, f9, ex, ey);
    ux = (1-obstacle) .* ux;
    uy = (1-obstacle) .* uy;



    sgtitle(sprintf(' Simulation - t = %d / %d', t, tmax));
    

    subplot(3,1,1);
    imagesc(sqrt((ux.^2+uy.^2)));
    colorbar;
    caxis([0 0.1]);
    title('Norme de la vitesse');
    axis ij; 
    drawnow;
    

    [startx, starty] = meshgrid(1, 1:5:Ny);
    subplot(3,1,2);
    imagesc(sqrt(ux.^2+uy.^2));
    colorbar;
    caxis([0 0.1]);
    hold on;
    contour(X, Y, obstacle, [0.5 0.5], 'w-', 'LineWidth', 1.5);
    sl = streamline(X, Y, ux, uy, startx, starty);
    set(sl, 'Color', 'w', 'LineWidth', 0.8);
    hold off;
    title('Lignes de courant de vitesse');
    axis ij;
    drawnow;
    

    
    [duy_dx, duy_dy] = gradient(uy, 1, 1); 
    [dux_dx, dux_dy] = gradient(ux, 1, 1); 
    vor = abs(duy_dx - dux_dy);    
    subplot(3,1,3);
    contourf(X,Y,vor,10)
    colorbar;
    caxis([0 0.02]);
    title('Vorticité (valeur absolue)');
    axis ij; 
    drawnow;

    frame = getframe(gcf);
    writeVideo(video, frame);

    t = t + 1;
end     
close(video);