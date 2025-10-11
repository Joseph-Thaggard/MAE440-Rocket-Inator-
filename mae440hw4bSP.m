
gamma = [1.2,1.3];
areavec = 1:1:100;
mach = 0.1:0.01:10;
[super,sub] = ag2mach(gamma,areavec);
areaRatio = machg2a(gamma,mach);
t0plot = stagT(gamma,mach);
p0plot = stagP(gamma,mach);
hold on
yyaxis right
plot(mach,areaRatio())
ylim([1,100])
set(gca, 'XScale', 'log', 'YScale', 'log');
ylabel('Area Ratio')
yyaxis left
plot(mach, t0plot);
plot(mach, p0plot);
set(gca, 'XScale', 'log', 'YScale', 'log');
xlim([0.1,10])
ylim([0.001,2])
xlabel('Mach');
ylabel('Ratio (T/T_0 and P/P_0)');
grid on;
