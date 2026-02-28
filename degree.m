clc;
close all;
clear all;

% ---- Angle Inputs ----
tmin = input('The lower bound of theta in degree= ');
tmax = input('The upper bound of theta in degree= ');
pmin = input('The lower bound of phi in degree= ');
pmax = input('The upper bound of phi in degree= ');

% ---- Convert to radians ----
thmin = tmin*pi/180;
thmax = tmax*pi/180;
phmin = pmin*pi/180;
phmax = pmax*pi/180;

dth = thmax - thmin;
dph = phmax - phmin;

% ---- Create meshgrid ----
theta = linspace(thmin,thmax,1000);
phi   = linspace(phmin,phmax,1000);
[THETA,PHI] = meshgrid(theta,phi);

% ---- Field Pattern Input ----
x = input('The field pattern : E(THETA,PHI)= ','s');
E = str2func(['@(THETA,PHI)' x]);

% ---- Power Pattern Input ----
y = input('The power pattern : P(THETA,PHI)= ','s');
P = str2func(['@(THETA,PHI)' y]);

% ---- Evaluate Power Pattern ----
Pn = P(THETA,PHI);

% ---- Beam Area Calculation ----
integrand = Pn .* sin(THETA);
BeamArea = trapz(phi , trapz(theta , integrand , 2));

% ---- Print Inputs ----
fprintf('\nInput Parameters:\n');
fprintf('Theta = %2.0f : %2.0f\n', tmin, tmax);
fprintf('Phi   = %2.0f : %2.0f\n', pmin, pmax);
fprintf('POWER PATTERN : %s\n', y);

% ---- Print Result ----
fprintf('\nOutput Parameters:\n');
fprintf('BEAM AREA (steradians)= %.2f sr\n', BeamArea);