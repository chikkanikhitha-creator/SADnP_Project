% Automated Acceptance Test for User Story 3
load_system('PoseEstimation');

% Configure simulation input
in = Simulink.SimulationInput('PoseEstimation');
in = in.setModelParameter('StopTime', '5.0');
% Command: 0.2 m/s forward velocity, 0.0 rad steer angle
in = in.setExternalInput([[0; 5], [0.2; 0.2], [0.0; 0.0]]);
out = sim(in);

% Extract signal arrays safely from out.yout by index or name
if isprop(out, 'yout') && ~isempty(out.yout)
    try
        % Index 1: Pose_X_m, Index 2: Pose_Psi_rad, Index 3: Pose_Y_m
        x_data = out.yout{1}.Values.Data;
        y_data = out.yout{3}.Values.Data;
        psi_data = out.yout{2}.Values.Data;
    catch
        x_data = out.yout{1}.Values.Data;
        y_data = out.yout{2}.Values.Data;
        psi_data = out.yout{3}.Values.Data;
    end
else
    error('Simulation output dataset out.yout not found.');
end

x_final = double(x_data(end));
y_final = double(y_data(end));
psi_final = double(psi_data(end));

fprintf('\n===========================================\n');
fprintf('       SPRINT 1 ACCEPTANCE TEST RESULT      \n');
fprintf('===========================================\n');
fprintf('Commanded Distance : 1.000 m\n');
fprintf('Measured Distance X: %.3f m\n', x_final);
fprintf('Lateral Drift Y    : %.4f m\n', y_final);
fprintf('Heading Error Psi  : %.4f rad\n', psi_final);
fprintf('-------------------------------------------\n');
assert(abs(x_final - 1.0) <= 0.05, 'UAC Fail: Longitudinal error exceeds 5%%!');
fprintf('TEST STATUS: PASSED (All UAC Criteria Met)\n');
fprintf('===========================================\n\n');
