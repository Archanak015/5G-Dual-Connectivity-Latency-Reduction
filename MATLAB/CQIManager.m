function cqiStatus = CQIManager(rsrpMN, rsrpSN, simParams)
% CQIMANAGER Continuously monitors channel quality of MN and SN links.
%
% Converts RSRP(MN) and RSRP(SN) to CQI indices, identifies the active
% primary link quality, and flags whether link quality is below threshold.

    cqiMN = calculateCQI(rsrpMN, simParams);
    cqiSN = calculateCQI(rsrpSN, simParams);

    cqiStatus.cqiMN           = cqiMN;
    cqiStatus.cqiSN           = cqiSN;
    cqiStatus.bestCQI         = max(cqiMN, cqiSN);
    cqiStatus.servingCQI      = cqiMN;
    if cqiSN > cqiMN
        cqiStatus.preferredNode = 'SN';
        cqiStatus.servingCQI    = cqiSN;
    else
        cqiStatus.preferredNode = 'MN';
    end
    cqiStatus.belowThreshold  = (cqiMN < simParams.cqiThreshold) && ...
                                (cqiSN < simParams.cqiThreshold + 2);
end
