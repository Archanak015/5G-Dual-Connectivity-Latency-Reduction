function [pktMN, pktSN] = packetDuplicator(packet, dupEnabled)
% PACKETDUPLICATOR Generates identical PDCP PDUs for MN and SN paths when enabled.
%
% Inputs:
%   packet     - Original packet struct with id, seqNum, timestamp, sizeBytes
%   dupEnabled - Boolean flag from Duplication Controller
%
% Outputs:
%   pktMN      - Packet copy routed to Master Node (gNB-1)
%   pktSN      - Identical duplicate routed to Secondary Node (gNB-2), or empty

    pktMN = packet;
    pktMN.path = 'MN';
    pktMN.isDuplicate = false;

    if dupEnabled
        pktSN = packet;
        pktSN.path = 'SN';
        pktSN.isDuplicate = true;
    else
        pktSN = [];
    end
end
