function latencyMs = latencyCalculator(distM, rsrpDbm, inHandoff, mode, simParams)
% LATENCYCALCULATOR Computes single-link packet latency (ms) including propagation,
% processing, channel fading, and handoff queuing components.
%
% Modes:
%   'basic_dc'   - Algorithm 1: Reactive RRC handoff overhead & buffer queuing
%   'adaptive'   - Algorithm 2: Optimized PDCP link processing

    propDelayMs = (distM / simParams.speedOfLight) * 1000.0;

    if strcmp(mode, 'basic_dc')
        if inHandoff
            procDelayMs = 15.0 + rand() * 10.0;      % RRC handoff overhead
            queueDelayMs = rand() * 25.0;            % Handoff buffer queuing
        else
            procDelayMs = 5.0 + rand() * 5.0;        % Standard RLC/PDCP delay
            queueDelayMs = 0.0;
        end
        fadingDelayMs = double(rsrpDbm < -90.0) * rand() * 20.0;
        latencyMs = propDelayMs + procDelayMs + fadingDelayMs + queueDelayMs;
    else
        procDelayMs = 5.0 + rand() * 3.0;            % Streamlined PDCP processing
        fadingDelayMs = double(rsrpDbm < -90.0) * rand() * 10.0;
        latencyMs = propDelayMs + procDelayMs + fadingDelayMs;
    end
end
