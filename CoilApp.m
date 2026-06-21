
mu0 = 4 * pi * 10^-7; 


disp('-------------------------------------------------------');
disp('Please enter the following parameters:');
disp('(Note: Lengths are in millimeters [mm], Current in Amperes [A])');
disp('-------------------------------------------------------');


coil_OD   = input('Coil Outer Diameter (mm): ') / 1000;   
coil_ID   = input('Coil Inner Diameter (mm): ') / 1000;   
coil_L    = input('Coil Height/Length (mm): ') / 1000;    
wire_d    = input('Wire Diameter (mm): ') / 1000;         
current_I = input('Coil Current (DC) (Amperes): ');

disp(' '); 


mag_D     = input('Magnet Diameter (mm): ') / 1000;       
mag_L     = input('Magnet Height (mm): ') / 1000;         
mag_Br    = input('Magnet Remanence (Br) [e.g., 1.2 Tesla for N35]: ');


r_layers = (coil_ID/2 + wire_d/2) : wire_d : (coil_OD/2 - wire_d/2);
z_turns  = (-coil_L/2 + wire_d/2) : wire_d : (coil_L/2 - wire_d/2);  


[R_grid, Z_grid] = meshgrid(r_layers, z_turns);
R_vec = R_grid(:); 
Z_vec = Z_grid(:); 


N_layers = length(r_layers);       
N_per_layer = length(z_turns);     
N_total = length(R_vec);          
Wire_Area = pi * (wire_d/2)^2;     
J = current_I / Wire_Area;         


mag_Radius = mag_D / 2;
mag_Volume = pi * (mag_Radius^2) * mag_L;
mag_Moment = (mag_Br / mu0) * mag_Volume; 


fprintf('\n=========================================\n');
fprintf('CALCULATION RESULTS:\n');
fprintf('-----------------------------------------\n');
fprintf('Total Number of Turns (Approx) : %d\n', N_total);
fprintf('Wire Cross-Sectional Area      : %.3e m^2\n', Wire_Area);
fprintf('Current Density (J)            : %.2f A/m^2\n', J);
fprintf('Magnet Magnetic Moment (m)     : %.4f A*m^2\n', mag_Moment);
fprintf('=========================================\n');



disp('Running simulation... Please wait...');


z_range = linspace(-2*coil_L, 2*coil_L, 200); 
Force_z = zeros(size(z_range)); 


for k = 1:length(z_range)
    z_mag = z_range(k); 
    
    
    delta_z = z_mag - Z_vec; 
    
    
    numerator = -3 * mu0 * current_I .* (R_vec.^2) .* delta_z;
    
    
    denominator = 2 * ((R_vec.^2 + delta_z.^2).^(2.5));
    
    
    dB_dz_contribution = numerator ./ denominator;
    
  
    total_gradient = sum(dB_dz_contribution);
    
  
    Force_z(k) = mag_Moment * total_gradient;
end



figure('Name', 'Air Core Coil Simulation', 'NumberTitle', 'off', 'Color', 'w');


plot(z_range * 1000, Force_z, 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]); 
grid on;
box on;


title('Magnet Position vs. Electromagnetic Force', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Magnet Position (z) [mm]', 'FontSize', 12);
ylabel('Magnetic Force (F_z) [Newton]', 'FontSize', 12);


xline(-coil_L/2 * 1000, '--k', 'Coil Inlet');
xline(coil_L/2 * 1000, '--k', 'Coil Outlet');
yline(0, 'k-', 'Alpha', 0.3); 


legend({'Magnetic Force', 'Coil Boundaries'}, 'Location', 'northeast');


dim = [.15 .6 .3 .3];
str = {['Coil Current: ' num2str(current_I) ' A'],...
       ['Total Turns: ' num2str(N_total)],...
       ['Max Force: ' num2str(max(abs(Force_z)), '%.3f') ' N']};
annotation('textbox',dim,'String',str,'FitBoxToText','on','BackgroundColor','white');

disp('Simulation complete. Plot generated.');