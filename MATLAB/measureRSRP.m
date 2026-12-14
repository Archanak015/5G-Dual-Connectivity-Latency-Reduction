function [rsrpMN, rsrpSN, distMN, distSN] = measureRSRP(uePos, gNB1, gNB2, simParams)
% MEASURERSRP Computes RSRP (dBm) from Master Node (gNB-1) and Secondary Node (gNB-2).
%
% Uses 3GPP Urban Macro (UMa) path loss model with configurable log-normal shadowing
% and clamps outputs within [rsrpMinDbm, rsrpMaxDbm] (-120 dBm to -60 dBm).

    distMN = norm(uePos(1:2) - gNB1.position(1:2));
    distSN = norm(uePos(1:2) - gNB2.position(1:2));

    % 3GPP UMa Path Loss: PL(d) = 128.1 + 37.6 * log10(d_km)
    plMN = 128.1 + 37.6 * log10(max(distMN / 1000.0, 0.001));
    plSN = 128.1 + 37.6 * log10(max(distSN / 1000.0, 0.001));

    % Add zero-mean log-normal shadowing
    shadowMN = simParams.shadowingStdDb * randn();
    shadowSN = simParams.shadowingStdDb * randn();

    rsrpMN = gNB1.txPowerDbm - plMN + shadowMN;
    rsrpSN = gNB2.txPowerDbm - plSN + shadowSN;

    % Clamp to realistic 5G NR measurement range [-120, -60] dBm
    rsrpMN = min(max(rsrpMN, simParams.rsrpMinDbm), simParams.rsrpMaxDbm);
    rsrpSN = min(max(rsrpSN, simParams.rsrpMinDbm), simParams.rsrpMaxDbm);
end
