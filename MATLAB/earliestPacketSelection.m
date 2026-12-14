function [selectedLatencyMs, winningPath, discardedCount] = earliestPacketSelection(latMN, latSN, dupEnabled)
% EARLIESTPACKETSELECTION Receiver PDCP reordering & earliest-arrival selector.
%
% When PDCP duplication is active, accepts whichever copy arrives first
% (minimum latency) and forwards the duplicate to discardDuplicate.m.

    if dupEnabled && ~isempty(latSN)
        if latMN <= latSN
            selectedLatencyMs = latMN;
            winningPath = 'MN';
        else
            selectedLatencyMs = latSN;
            winningPath = 'SN';
        end
        discardedCount = discardDuplicate(1);
    else
        selectedLatencyMs = latMN;
        winningPath = 'SinglePath';
        discardedCount = discardDuplicate(0);
    end
end
