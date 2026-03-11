% skript snazici se overit zda perspektiva s pouzitou hloubkou
% deformuje usecky na hyperboly: Tato perspektiva NE

close all

P1 = [.8,1,-1]';
P2 = [2.1,0.5,-4]';
z0 = 5;

figure 
h = scatter3(0,0,z0,'filled');  %vykresleni pozice kamery
hold on
plot3([0,0],[0,0],[0,z0],'Color',[0 0.4470 0.7410],'LineWidth',1)
xlabel('x')
ylabel('y')
zlabel('z')
view([-165 38])

t = linspace(0,1,11);

% kartezske
line12 = t.*P2 + (1-t).*P1;

line12x = line12(1,:);
line12y = line12(2,:);
line12z = line12(3,:);

plot3(line12x,line12y,line12z,'LineWidth',2.5)
grid on

%perspektiva
Tproj = perspect_project_matrix(z0);
line12H = cart2hom(line12); % jednicky v poslednim radu jsou jakoby taky interpolovane, ale mezi 1 a 1, takze nic
line12Hpersp = Tproj * line12H;
line12Kpersp = hom2cart(line12Hpersp);

TprojWithZ = Tproj;
TprojWithZ(3,3) = 1;
line12HperspWithZ = TprojWithZ * line12H;
line12KperspWithZ = hom2cart(line12HperspWithZ);

%zpatky v kartezskych
line12xpersp = line12Kpersp(1,:);
line12ypersp = line12Kpersp(2,:);
line12zpersp = line12Kpersp(3,:); %mely by byt nuly

plot3(line12xpersp,line12ypersp,line12zpersp,'LineWidth',2.5) %promitnuty objekt (je to primka, coz jsme mj. chteli overit)
plot3([line12x(1) 0],[line12y(1) 0],[line12z(1) z0],'k:') %pomocna spojnice
plot3([line12x(end) 0],[line12y(end) 0],[line12z(end) z0],'k:') %pomocna spojnice

line12xperspWithZ = line12KperspWithZ(1,:);
line12yperspWithZ = line12KperspWithZ(2,:);
line12zperspWithZ = line12KperspWithZ(3,:);

plot3(line12xperspWithZ,line12yperspWithZ,line12zperspWithZ,'LineWidth',2.5,'LineStyle',':') %promitnuty objekt vcetne Z-souradnice
plot3([line12x(1) 0],[line12y(1) 0],[line12z(1) 0],'k:') %pomocna spojnice
plot3([line12x(end) 0],[line12y(end) 0],[line12z(end) 0],'k:') %pomocna spojnice

%projekcni rovina
plot3([0 2.5],[0 0],[0 0],'k')
plot3([0 0],[0 1.1],[0 0],'k')
plot3([0 2.5],[1.1 1.1],[0 0],'k')
plot3([2.5 2.5],[1.1 0],[0 0],'k')
