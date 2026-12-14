%% Programmatic Builder for Simulink Model: 5G_DC_Model.slx
% Constructs the complete Simulink block diagram for:
%   UE Packet Generator -> MN & SN Delay Blocks -> CQI Decision Block ->
%   Switch -> Packet Duplication -> Merge -> Earliest Packet Selection ->
%   Scope & Performance Display.
%
% Usage in MATLAB:
%   cd Simulink
%   build_5G_DC_Model

modelName = '5G_DC_Model';
if bdIsLoaded(modelName)
    close_system(modelName, 0);
end
if exist([modelName '.slx'], 'file')
    delete([modelName '.slx']);
end

new_system(modelName);
open_system(modelName);

set_param(modelName, 'StopTime', '30', 'FixedStep', '0.1', 'Solver', 'FixedStepDiscrete');

%% 1. Source Blocks: UE Packet Generator & CQI Signal
add_block('simulink/Sources/Pulse Generator', [modelName '/UE_Packet_Generator'], ...
    'Position', [40, 120, 110, 160], 'Period', '0.1', 'PulseWidth', '50');

add_block('simulink/Sources/Repeating Sequence', [modelName '/CQI_Monitor_Signal'], ...
    'Position', [40, 260, 110, 300], ...
    'rep_seq_t', '[0 12.5 15 17.5 30]', ...
    'rep_seq_y', '[14 9 7 9 14]');

add_block('simulink/Sources/Constant', [modelName '/CQI_Threshold'], ...
    'Position', [40, 340, 110, 370], 'Value', '10');

%% 2. Master Node (MN) and Secondary Node (SN) Delay Blocks
add_block('simulink/Discrete/Delay', [modelName '/Master_Node_Delay_Block'], ...
    'Position', [230, 80, 310, 120], 'DelayLength', '1');

add_block('simulink/Discrete/Delay', [modelName '/Secondary_Node_Delay_Block'], ...
    'Position', [230, 175, 310, 215], 'DelayLength', '1');

%% 3. CQI Decision Block (Relational Operator + MATLAB Function)
add_block('simulink/Logic and Bit Operations/Relational Operator', ...
    [modelName '/CQI_Decision_Block'], ...
    'Position', [230, 275, 300, 325], 'Operator', '<');

%% 4. Packet Duplication & Switch
add_block('simulink/Signal Routing/Switch', [modelName '/Duplication_Switch'], ...
    'Position', [410, 165, 460, 225], 'Threshold', '0.5');

add_block('simulink/Math Operations/Gain', [modelName '/Packet_Duplication'], ...
    'Position', [330, 225, 385, 260], 'Gain', '1');

%% 5. Merge & Earliest Packet Selection (MinMax)
add_block('simulink/Signal Routing/Merge', [modelName '/Path_Merge'], ...
    'Position', [520, 125, 570, 175], 'Inputs', '2');

add_block('simulink/Math Operations/MinMax', [modelName '/Earliest_Packet_Selection'], ...
    'Position', [620, 130, 680, 180], 'Function', 'min', 'Inputs', '2');

%% 6. Sinks: Scope, Display, Performance Measurement
add_block('simulink/Sinks/Scope', [modelName '/Latency_Scope'], ...
    'Position', [760, 125, 810, 175]);

add_block('simulink/Sinks/Display', [modelName '/Performance_Display'], ...
    'Position', [760, 215, 850, 255]);

add_block('simulink/Sinks/To Workspace', [modelName '/Performance_Measurement'], ...
    'Position', [760, 290, 860, 330], 'VariableName', 'sim_latency_out');

%% Connect Blocks
add_line(modelName, 'UE_Packet_Generator/1', 'Master_Node_Delay_Block/1');
add_line(modelName, 'UE_Packet_Generator/1', 'Secondary_Node_Delay_Block/1');
add_line(modelName, 'CQI_Monitor_Signal/1', 'CQI_Decision_Block/1');
add_line(modelName, 'CQI_Threshold/1', 'CQI_Decision_Block/2');

add_line(modelName, 'Secondary_Node_Delay_Block/1', 'Packet_Duplication/1');
add_line(modelName, 'Packet_Duplication/1', 'Duplication_Switch/1');
add_line(modelName, 'CQI_Decision_Block/1', 'Duplication_Switch/2');
add_line(modelName, 'Master_Node_Delay_Block/1', 'Duplication_Switch/3');

add_line(modelName, 'Master_Node_Delay_Block/1', 'Earliest_Packet_Selection/1');
add_line(modelName, 'Duplication_Switch/1', 'Earliest_Packet_Selection/2');
add_line(modelName, 'Earliest_Packet_Selection/1', 'Latency_Scope/1');
add_line(modelName, 'Earliest_Packet_Selection/1', 'Performance_Display/1');
add_line(modelName, 'Earliest_Packet_Selection/1', 'Performance_Measurement/1');

save_system(modelName, [modelName '.slx']);
fprintf('Successfully generated Simulink model: %s.slx\n', modelName);
