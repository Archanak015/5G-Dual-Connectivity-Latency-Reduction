function schedule = packetScheduler(cqiStatus, dupEnabled, ueX, simParams)
% PACKETSCHEDULER Allocates radio path(s) for transmission based on CQI and duplication mode.
%
% Outputs a schedule struct specifying active nodes and radio resource units.

    if dupEnabled
        schedule.useMN = true;
        schedule.useSN = true;
        schedule.primaryNode = cqiStatus.preferredNode;
        schedule.resourceUnits = 2; % Both MN and SN bearers active
    else
        if ueX < simParams.handoffStartX || strcmp(cqiStatus.preferredNode, 'MN')
            schedule.useMN = true;
            schedule.useSN = false;
            schedule.primaryNode = 'MN';
        else
            schedule.useMN = false;
            schedule.useSN = true;
            schedule.primaryNode = 'SN';
        end
        schedule.resourceUnits = 1; % Single active bearer
    end
end
