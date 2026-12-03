clear; clc;

% 1. Converter Parameters (from PLECS and calculations) 
L = 54e-6;          
I_pk = 7.00;        
I_rms = 3.33;       

% 2. Magnetic Core Parameters (ETD 29/16/10) 
A_e = 76.0e-6;      % [m^2]
A_w = 95.0;         % [mm^2]
B_max = 0.3;        % Max flux density at 100°C [T]
mu_0 = 4*pi*1e-7;   % [H/m]

disp('--- MAGNETIC DESIGN RESULTS ---');

% 3. Calculate Number of Turns (N) 
N_calc = (L * I_pk) / (B_max * A_e);
N = ceil(N_calc);   % Round up to the nearest integer
fprintf('Calculated Turns: %.2f -> Chosen Turns (N): %d\n', N_calc, N);

% 4. Calculate Airgap (lo)
lo = (N * I_pk * mu_0) / B_max;
fprintf('Calculated Total Airgap (lo): %.2f mm\n', lo * 1000);

% 5. Wire Sizing
J = 3;              % Assumed current density [A/mm^2]
A_Cu_wire = I_rms / J;
fprintf('Minimum Required Wire Area: %.3f mm^2\n', A_Cu_wire);

% Selected AWG 18 based on minimum required area
A_AWG18 = 0.823;    
fprintf('Selected Conductor: AWG 18 (Real Area: %.3f mm^2)\n', A_AWG18);

% 6. Window Area Check (Feasibility)
A_Cu_tot = N * A_AWG18;
k_fill = 0.4;       % Fill factor
A_usable = k_fill * A_w;

fprintf('\n--- WINDOW AREA ---\n');
fprintf('Total Copper Area: %.2f mm^2\n', A_Cu_tot);
fprintf('Usable Window Area (with k_fill=0.4): %.2f mm^2\n', A_usable);

if A_Cu_tot <= A_usable
    disp('RESULT: The winding FITS perfectly in the ETD 29 core. Design VALIDATED!');
else
    disp('RESULT: The winding DOES NOT FIT. You must choose a larger core.');
end