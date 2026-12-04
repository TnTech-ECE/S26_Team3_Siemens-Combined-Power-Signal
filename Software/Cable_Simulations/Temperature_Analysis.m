clear

% Load the temperature data from a file
tempdata = readtable('Cable Data\Temp Data 11-24-26.csv');

% Extract all the parts of the temperature array and set the time
TxTemp = tempdata.TxTempCelsius;
TxTime = duration(string(tempdata.TxTimeDelta), 'InputFormat','mm:ss.S');
MiddleTemp = tempdata.MiddleTempCelsius;
MiddleTime = duration(string(tempdata.MiddleTimeDelta), 'InputFormat','mm:ss.S');
RxTemp = tempdata.RxTempCelsius;
RxTime = duration(string(tempdata.RxTimeDelta), 'InputFormat','mm:ss.S');

TxColor = '#2effee'; %Teal
MiddleColor = '#fbb1ff'; % Pink
RxColor = '#ffea00'; %Yella

% Plot the temperatures on the same axis
plot(TxTime, polyval(polyfit(seconds(TxTime), TxTemp, 1), seconds(TxTime)), 'Color', TxColor)
hold on
plot(MiddleTime, polyval(polyfit(seconds(MiddleTime), MiddleTemp, 1), seconds(MiddleTime)), 'Color', MiddleColor)
plot(RxTime, polyval(polyfit(seconds(RxTime), RxTemp, 1), seconds(RxTime)), 'Color', RxColor)
Midplt = scatter(MiddleTime, MiddleTemp, 'MarkerFaceColor', MiddleColor, 'MarkerEdgeColor', MiddleColor, 'DisplayName', 'Cable');
scatter(TxTime, TxTemp, 'MarkerFaceColor', TxColor, 'MarkerEdgeColor', TxColor, 'DisplayName', 'Tx');
Rxplt = scatter(RxTime, RxTemp, 'MarkerFaceColor', RxColor, 'MarkerEdgeColor', RxColor, 'DisplayName', 'Rx');
hold off
xtickformat('mm:ss')
legend('Tx', 'Cable', 'Rx', 'Location','northwest');
xlabel('Time [mm:ss]')
ylabel('Temperature [\circ C]')
title('Temperature Data')