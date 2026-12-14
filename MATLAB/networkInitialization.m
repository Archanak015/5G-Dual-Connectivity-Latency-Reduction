function [simParams, gNB1, gNB2, ue, receiver, logger] = networkInitialization()
% NETWORKINITIALIZATION Initializes 5G NR Dual Connectivity network parameters and nodes.
%
% Outputs:
%   simParams - Struct containing RF, mobility, packet, and CQI threshold settings
%   gNB1      - Master Node (MN) configuration struct
%   gNB2      - Secondary Node (SN) configuration struct
%   ue        - Mobile User Equipment (UE) state struct
%   receiver  - Destination receiver node struct
%   logger    - Pre-allocated performance logger struct

    rng(42);

    %% Simulation & RF Parameters
    simParams.simTime           = 30.0;      % Total simulation duration (seconds)
    simParams.packetInterval    = 0.1;       % Packet generation interval (100 ms)
    simParams.timeSteps         = 0:simParams.packetInterval:simParams.simTime;
    simParams.numPackets        = length(simParams.timeSteps); % 301 packets
    simParams.carrierFreqHz     = 3.5e9;     % 3.5 GHz (n78 5G NR band)
    simParams.bandwidthHz       = 100e6;     % 100 MHz channel bandwidth
    simParams.packetSizeBytes   = 1024;      % 1024 Bytes per packet
    simParams.packetSizeBits    = simParams.packetSizeBytes * 8;
    simParams.speedOfLight      = 3.0e8;     % m/s

    %% RSRP & CQI Adaptive Threshold Parameters
    simParams.rsrpMinDbm        = -120.0;    % Minimum RSRP bound (dBm)
    simParams.rsrpMaxDbm        = -60.0;     % Maximum RSRP bound (dBm)
    simParams.cqiMin            = 1;         % Minimum 5G NR CQI index
    simParams.cqiMax            = 15;        % Maximum 5G NR CQI index
    simParams.cqiThreshold      = 10;        % Configurable adaptive duplication threshold
    simParams.shadowingStdDb    = 1.5;       % Log-normal shadowing std dev (dB)

    %% Network Topology (x, y, z in meters)
    gNB1.name           = 'gNB-1 (Master Node)';
    gNB1.role           = 'MN';
    gNB1.position       = [0, 0, 25];
    gNB1.txPowerDbm     = 22.0;              % Effective EIRP-adjusted Tx power (dBm)
    gNB1.coverageRadius = 175.0;

    gNB2.name           = 'gNB-2 (Secondary Node)';
    gNB2.role           = 'SN';
    gNB2.position       = [400, 0, 25];
    gNB2.txPowerDbm     = 22.0;
    gNB2.coverageRadius = 175.0;

    %% UE Mobility & Receiver Configuration
    ue.name             = 'UE-1 (Mobile)';
    ue.startPosition    = [-100, 50, 1.5];
    ue.position         = ue.startPosition;
    ue.velocityMps      = [20, 0, 0];        % 20 m/s along +X axis

    receiver.name       = 'UE-2 (Receiver)';
    receiver.position   = [450, 30, 1.5];

    %% Handoff Region Bounds (meters along X-axis)
    simParams.handoffStartX = 150.0;
    simParams.handoffEndX   = 250.0;

    %% Initialize Performance Logger
    logger = performanceLogger('init', simParams.numPackets);
end
