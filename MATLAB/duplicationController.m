function [dupEnabled, stateLabel] = duplicationController(cqiStatus, ueX, simParams)
% DUPLICATIONCONTROLLER Decides whether PDCP Packet Duplication should be ON or OFF.
%
% Adaptive Policy:
%   If serving CQI >= Threshold and outside degraded overlap: Single-Path Mode (OFF)
%   Else (CQI < Threshold): Enable PDCP Packet Duplication across MN + SN (ON)

    inOverlap = (ueX >= simParams.handoffStartX) && (ueX <= simParams.handoffEndX);
    activeCQI = cqiStatus.servingCQI;

    if (activeCQI < simParams.cqiThreshold) || (inOverlap && cqiStatus.cqiMN < simParams.cqiThreshold + 1)
        dupEnabled = true;
        stateLabel = 'DUPLICATION_ON';
    else
        dupEnabled = false;
        stateLabel = 'NORMAL_SINGLE_PATH';
    end
end
