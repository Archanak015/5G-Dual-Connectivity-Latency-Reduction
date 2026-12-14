function logger = performanceLogger(action, arg1, arg2)
% PERFORMANCELOGGER Logs per-packet metrics and exports CSV/summary reports.

    switch action
        case 'init'
            N = arg1;
            logger.time          = zeros(N, 1);
            logger.ueX           = zeros(N, 1);
            logger.rsrpMN        = zeros(N, 1);
            logger.rsrpSN        = zeros(N, 1);
            logger.cqiMN         = zeros(N, 1);
            logger.cqiSN         = zeros(N, 1);
            logger.dupFlag       = zeros(N, 1);
            logger.algo1Latency  = zeros(N, 1);
            logger.algo2Latency  = zeros(N, 1);
            logger.algo1Lost     = zeros(N, 1);
            logger.algo2Lost     = zeros(N, 1);
            logger.algo1Tput     = zeros(N, 1);
            logger.algo2Tput     = zeros(N, 1);
            logger.discarded     = zeros(N, 1);
            logger.resourceUnits = zeros(N, 1);

        case 'log'
            logger = arg1;
            idx = arg2.idx;
            logger.time(idx)          = arg2.time;
            logger.ueX(idx)           = arg2.ueX;
            logger.rsrpMN(idx)        = arg2.rsrpMN;
            logger.rsrpSN(idx)        = arg2.rsrpSN;
            logger.cqiMN(idx)         = arg2.cqiMN;
            logger.cqiSN(idx)         = arg2.cqiSN;
            logger.dupFlag(idx)       = arg2.dupFlag;
            logger.algo1Latency(idx)  = arg2.algo1Latency;
            logger.algo2Latency(idx)  = arg2.algo2Latency;
            logger.algo1Lost(idx)     = arg2.algo1Lost;
            logger.algo2Lost(idx)     = arg2.algo2Lost;
            logger.algo1Tput(idx)     = arg2.algo1Tput;
            logger.algo2Tput(idx)     = arg2.algo2Tput;
            logger.discarded(idx)     = arg2.discarded;
            logger.resourceUnits(idx) = arg2.resourceUnits;

        case 'export'
            logger = arg1;
            outDir = arg2;
            if ~exist(outDir, 'dir')
                mkdir(outDir);
            end
            T = table(logger.time, logger.ueX, logger.rsrpMN, logger.rsrpSN, ...
                      logger.cqiMN, logger.cqiSN, logger.dupFlag, ...
                      logger.algo1Latency, logger.algo2Latency, ...
                      logger.algo1Lost, logger.algo2Lost, ...
                      logger.algo1Tput, logger.algo2Tput, ...
                      logger.discarded, logger.resourceUnits, ...
                'VariableNames', {'Time_s', 'UE_X_m', 'RSRP_MN_dBm', 'RSRP_SN_dBm', ...
                                  'CQI_MN', 'CQI_SN', 'Duplication_ON', ...
                                  'Algo1_Latency_ms', 'Algo2_Latency_ms', ...
                                  'Algo1_Lost', 'Algo2_Lost', ...
                                  'Algo1_Tput_Mbps', 'Algo2_Tput_Mbps', ...
                                  'Duplicates_Discarded', 'Resource_Units'});
            writetable(T, fullfile(outDir, 'simulation_results.csv'));
    end
end
