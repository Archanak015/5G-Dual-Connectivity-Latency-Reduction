function cqi = calculateCQI(rsrpDbm, simParams)
% CALCULATECQI Maps measured RSRP (dBm) to 5G NR CQI index (1 to 15).
%
% Performs linear quantization over [rsrpMinDbm, rsrpMaxDbm] (-120 to -60 dBm)
% aligned with 3GPP TS 38.214 CQI reporting levels.

    normalized = (rsrpDbm - simParams.rsrpMinDbm) / ...
                 (simParams.rsrpMaxDbm - simParams.rsrpMinDbm);
    normalized = min(max(normalized, 0.0), 1.0);

    cqi = round(simParams.cqiMin + normalized * (simParams.cqiMax - simParams.cqiMin));
    cqi = min(max(cqi, simParams.cqiMin), simParams.cqiMax);
end
