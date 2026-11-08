% Automated Acceptance Test for User Story 4 (Steering Saturation)
load_system('SteeringLimiter');

in = Simulink.SimulationInput('SteeringLimiter');
in = in.setModelParameter('StopTime', '2.0');
% Inject step input commanding +45 degrees (exceeds physical rack limit)
in = in.setExternalInput([[0; 2], [45.0; 45.0]]);
out = sim(in);

steer_out = double(out.yout{1}.Values.Data);
steer_final_deg = steer_out(end) * (180 / pi);

fprintf('\n===========================================\n');
fprintf('    STEERING SATURATION ACCEPTANCE TEST    \n');
fprintf('===========================================\n');
fprintf('Commanded Input   : +45.00 deg (Over-limit)\n');
fprintf('Clamped Output    : %.2f deg\n', steer_final_deg);
fprintf('Allowed Threshold : +25.00 deg\n');
fprintf('-------------------------------------------\n');
assert(abs(steer_final_deg - 25.0) <= 0.01, 'UAC Fail: Output was not clamped to VEH_MaxSteerAngle_deg!');
fprintf('TEST STATUS: PASSED (Steering Protected)\n');
fprintf('===========================================\n\n');
