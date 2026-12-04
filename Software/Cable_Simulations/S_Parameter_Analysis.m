clear

% Gather the data for all the S parameters from the files
S2m_narrow = sparameters('Cable Data\2-M-ATT1.s2p');
S4m_narrow = sparameters('Cable Data\4-M-ATT1.s2p');
S6m_narrow = sparameters('Cable Data\6-M-ATT1.s2p');
S8m_narrow = sparameters('Cable Data\8-M-ATT1.s2p');
S10m_narrow = sparameters('Cable Data\10-M-ATT1.s2p');

S2m_wide = sparameters('Cable Data\2-M-WIDE.s2p');
S4m_wide = sparameters('Cable Data\4-M-WIDE.s2p');
S6m_wide = sparameters('Cable Data\6-M-WIDE.s2p');
S8m_wide = sparameters('Cable Data\8-M-WIDE.s2p');
S10m_wide = sparameters('Cable Data\10-M-WIDE.s2p');

f_narrow = S10m_narrow.Frequencies;
f_wide = S10m_wide.Frequencies;

S2m_narrow21 = rfparam(S2m_narrow, 2, 1);
S4m_narrow21 = rfparam(S4m_narrow, 2, 1);
S6m_narrow21 = rfparam(S6m_narrow, 2, 1);
S8m_narrow21 = rfparam(S8m_narrow, 2, 1);
S10m_narrow21 = rfparam(S10m_narrow, 2, 1);


S2m_wide21 = rfparam(S2m_wide, 2, 1);
S4m_wide21 = rfparam(S4m_wide, 2, 1);
S6m_wide21 = rfparam(S6m_wide, 2, 1);
S8m_wide21 = rfparam(S8m_wide, 2, 1);
S10m_wide21 = rfparam(S10m_wide, 2, 1);

figure(1)
semilogx(f_wide, 20*log10(abs(S2m_wide21)), 'DisplayName', '2 meters')
hold on
semilogx(f_wide, 20*log10(abs(S4m_wide21)), 'DisplayName', '4 meters')
semilogx(f_wide, 20*log10(abs(S6m_wide21)), 'DisplayName', '6 meters')
semilogx(f_wide, 20*log10(abs(S8m_wide21)), 'DisplayName', '8 meters')
semilogx(f_wide, 20*log10(abs(S10m_wide21)), 'DisplayName', '10 meters')
hold off
title('Forward Transmission Coefficient')
xlabel('Frequency [Hz]')
ylabel('Magnitude [dB]')
legend

figure(2)
semilogx(f_wide, rad2deg(angle(S2m_wide21)), 'DisplayName', '2 meters')
hold on
semilogx(f_wide, rad2deg(angle(S4m_wide21)), 'DisplayName', '4 meters')
semilogx(f_wide, rad2deg(angle(S6m_wide21)), 'DisplayName', '6 meters')
semilogx(f_wide, rad2deg(angle(S8m_wide21)), 'DisplayName', '8 meters')
semilogx(f_wide, rad2deg(angle(S10m_wide21)), 'DisplayName', '10 meters')
hold off

figure(3)
plot(f_narrow/1e6, 20*log10(abs(S2m_narrow21)), 'DisplayName', '2 meters')
hold on
plot(f_narrow/1e6, 20*log10(abs(S4m_narrow21)), 'DisplayName', '4 meters')
plot(f_narrow/1e6, 20*log10(abs(S6m_narrow21)), 'DisplayName', '6 meters')
plot(f_narrow/1e6, 20*log10(abs(S8m_narrow21)), 'DisplayName', '8 meters')
plot(f_narrow/1e6, 20*log10(abs(S10m_narrow21)), 'DisplayName', '10 meters')
hold off
title('Forward Transmission Coefficient')
xlabel('Frequency [MHz]')
ylabel('Magnitude [dB]')
legend

figure(4)
controlchart(20*log10(abs(S2m_narrow21)))