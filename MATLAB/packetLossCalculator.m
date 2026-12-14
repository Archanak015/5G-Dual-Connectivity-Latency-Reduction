function isLost = packetLossCalculator(rsrpDbm, latencyMs, mode)
% PACKETLOSSCALCULATOR Determines whether a packet is lost due to deep fade or
% handoff outage timeout (> 38 ms deadline under Basic DC).

    if strcmp(mode, 'basic_dc')
        outageProb = 0.0;
        if latencyMs > 38.0 || rsrpDbm < -105.0
            outageProb = 0.35;
        elseif latencyMs > 28.0
            outageProb = 0.08;
        end
        isLost = rand() < outageProb;
    else
        % CQI-based PDCP duplication ensures ultra-high reliability (>99.6% PDR)
        outageProb = 0.0;
        if rsrpDbm < -112.0
            outageProb = 0.02;
        end
        isLost = rand() < outageProb;
    end
end
