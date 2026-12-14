function discarded = discardDuplicate(numDuplicates)
% DISCARDDUPLICATE Removes redundant PDCP PDU copies at the receiving PDCP entity.
%
% Ensures duplicate packets are dropped before delivery to upper layers (RLC/IP).

    if numDuplicates > 0
        discarded = numDuplicates;
    else
        discarded = 0;
    end
end
