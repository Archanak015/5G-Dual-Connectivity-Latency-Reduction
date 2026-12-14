function plotResults(logger, simParams, figuresDir)
% PLOTRESULTS Generates publication-quality MATLAB plots saved to Figures/.

    if ~exist(figuresDir, 'dir')
        mkdir(figuresDir);
    end

    tStart = (simParams.handoffStartX - (-100)) / 20.0;
    tEnd   = (simParams.handoffEndX   - (-100)) / 20.0;

    % 1. CQI Plot
    f1 = figure('Visible', 'off', 'Position', [100, 100, 960, 480]);
    plot(logger.time, logger.cqiMN, 'b-', 'LineWidth', 1.8); hold on;
    plot(logger.time, logger.cqiSN, 'g-', 'LineWidth', 1.8);
    yline(simParams.cqiThreshold, 'r--', 'LineWidth', 1.5, 'Label', 'CQI Threshold');
    xlabel('Time (s)'); ylabel('CQI (1-15)');
    title('CQI Monitoring Across MN and SN Links');
    legend('CQI (MN)', 'CQI (SN)', 'Threshold'); grid on;
    saveas(f1, fullfile(figuresDir, '12_cqi_plot.png')); close(f1);

    % 2. RSRP Plot
    f2 = figure('Visible', 'off', 'Position', [100, 100, 960, 480]);
    plot(logger.time, logger.rsrpMN, 'b-', 'LineWidth', 1.8); hold on;
    plot(logger.time, logger.rsrpSN, 'g-', 'LineWidth', 1.8);
    xlabel('Time (s)'); ylabel('RSRP (dBm)');
    title('RSRP Measurement Over Mobility Trajectory');
    legend('RSRP (MN)', 'RSRP (SN)'); grid on;
    saveas(f2, fullfile(figuresDir, '13_rsrp_plot.png')); close(f2);

    % 3. Latency vs Time
    f3 = figure('Visible', 'off', 'Position', [100, 100, 960, 480]);
    plot(logger.time, logger.algo1Latency, 'b-', 'LineWidth', 1.8); hold on;
    plot(logger.time, logger.algo2Latency, 'Color', [0.95 0.5 0], 'LineWidth', 2.0, 'LineStyle', '--');
    xline(tStart, 'r--', 'Handoff Start'); xline(tEnd, 'r:', 'Handoff End');
    xlabel('Time (s)'); ylabel('Latency (ms)');
    title('Latency vs Time: Basic DC vs CQI-Adaptive PDCP Duplication');
    legend('Algorithm 1 (Basic DC)', 'Algorithm 2 (CQI-Adaptive PDCP)'); grid on;
    saveas(f3, fullfile(figuresDir, '15_latency_vs_time.png')); close(f3);

    % 4. Throughput vs Time
    f4 = figure('Visible', 'off', 'Position', [100, 100, 960, 480]);
    plot(logger.time, logger.algo1Tput, 'b-', 'LineWidth', 1.6); hold on;
    plot(logger.time, logger.algo2Tput, 'Color', [0.95 0.5 0], 'LineWidth', 1.8);
    xlabel('Time (s)'); ylabel('Throughput (Mbps)');
    title('Instantaneous Throughput Comparison');
    legend('Algorithm 1 (Basic DC)', 'Algorithm 2 (CQI-Adaptive PDCP)'); grid on;
    saveas(f4, fullfile(figuresDir, '16_throughput_vs_time.png')); close(f4);

    % 5. Average Latency Bar Comparison
    f5 = figure('Visible', 'off', 'Position', [100, 100, 720, 480]);
    bar([mean(logger.algo1Latency), mean(logger.algo2Latency)]);
    set(gca, 'XTickLabel', {'Algorithm 1 (Basic DC)', 'Algorithm 2 (Adaptive PDCP)'});
    ylabel('Average Latency (ms)');
    title('Average Latency Comparison'); grid on;
    saveas(f5, fullfile(figuresDir, '18_average_latency_comparison.png')); close(f5);
end
