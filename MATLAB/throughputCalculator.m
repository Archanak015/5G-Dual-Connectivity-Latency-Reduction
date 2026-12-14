function throughputMbps = throughputCalculator(latencyMs, isLost, simParams)
% THROUGHPUTCALCULATOR Computes instantaneous user-plane throughput (Mbps).
%
% Based on packet size (1024 Bytes) delivered over effective packet delay.

    if isLost || latencyMs <= 0
        throughputMbps = 0.0;
    else
        latencySec = latencyMs / 1000.0;
        throughputMbps = (simParams.packetSizeBits / latencySec) / 1e6;
    end
end
