%Cantilever Beam with Point Load at Free End
%Input Data
L=0.5;   % Length(m)
P=1000;  % Load(N)
E=210e9; % Young's Modulus(Pa)
YS=220.6e6; % Yield Strength(Pa)
b=0.04;  % Breadth(m)
h=0.02;  % Height(m)

%Properties
I=b*h^3/12;
c=h/2;

%Results
M_max=P*L;
Sigma_max=M_max*c/I;
FOS=YS/Sigma_max;
Delta_max=P*L^3/(3*E*I);
Sigma_20=P*(L-0.02)*c/I;
fprintf("Maximum Stress: %.2f MPa\n",Sigma_max/1e6);
fprintf("Maximum Deflection: %.2f mm\n",Delta_max*1000);
fprintf("Factor of Safety: %.2f\n",FOS);
fprintf("Stress 20 mm from wall: %.1f MPa\n",Sigma_20/1e6);

%Equations x measured from free end
x=0:L/500:L;
V=P*ones(size(x));
M=-P*x;
Y=(-P/(6*E*I)).*(x.^3-3*L^2.*x+2*L^3);

%Plots
figure;
subplot(3,1,1);plot(x,V,'k-');grid on;xlabel('x(m)');ylabel('V(N)');title('Shear Force Diagram');ylim([0 1200]);
subplot(3,1,2);plot(x,M,'b-');grid on;xlabel('x(m)');ylabel('M(Nm)');title('Bending Moment Diagram');
subplot(3,1,3);plot(x*1e3,Y*1e3,'r-');grid on;xlabel('x(mm)');ylabel('y(mm)');title('Deflection Curve');

exportgraphics(gcf,'sfd_bmd.png','Resolution',300);

%Convergence
size_mm=[10 7.37 5 3 2];
stress=[180.8 181.9 186.9 211.7 248.3];
disp_mm=[7.413 7.415 7.417 7.418 7.419];
figure;
subplot(2,1,1);plot(size_mm,stress,'-o');set(gca,'XDir','reverse');grid on;ylabel('Max stress (MPa)');title('Mesh convergence');
subplot(2,1,2);plot(size_mm,disp_mm,'-o');set(gca,'XDir','reverse');grid on;xlabel('Element size (mm)');ylabel('Max displacement (mm)');

exportgraphics(gcf,'convergence.png','Resolution',300);
