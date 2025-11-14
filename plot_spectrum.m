function plot_spectrum(sig, title_str, N)
    Sf = fft(sig);
    f  = (-(N/2):(N/2-1))*(1/N);

    figure;
    subplot(2,1,1);
    plot(f, fftshift(abs(Sf)), 'LineWidth', 1.5);
    grid on;
    title(['Magnitude Spectrum of ', title_str]);

    subplot(2,1,2);
    plot(f, fftshift(angle(Sf)), 'LineWidth', 1.5);
    grid on;
    title(['Phase Spectrum of ', title_str]);
end
