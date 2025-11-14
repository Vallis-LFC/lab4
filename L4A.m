%A.1
% Original signal
N = 100; 
PulseWidth = 10;
t = [0:1:(N-1)];
x = [ones(1, PulseWidth), zeros(1, N - PulseWidth)];

% Compute convolution
z = conv(x, x);

% Time axis for z(t)
t_z = 0:length(z)-1;

% Plot z(t)
figure;
stairs(t_z, z, 'LineWidth', 1.5);
grid on;
xlabel('t');
ylabel('z(t) = x(t) * x(t)');
title('Self-Convolution of the Pulse Signal');


%A.2
% Compute frequency-domain product
Xf = fft(x);  % Compute the FFT of the original signal
Zf = Xf .* Xf;   % element-wise multiplication

% Frequency vector
f = (-(N/2):(N/2-1))*(1/N);

% Plot magnitude and phase of Z(ω)
figure;
subplot(2,1,1);
plot(f, fftshift(abs(Zf)), 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|Z(\omega)|');
title('Magnitude Spectrum of Z(\omega)');

subplot(2,1,2);
plot(f, fftshift(angle(Zf)), 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('∠Z(\omega)');
title('Phase Spectrum of Z(\omega)');

%A.3
% Compute FFT of z(t)
Zf = fft(z);

% Length of z
Nz = length(z);

% Frequency vector for z
fz = (-(Nz/2):(Nz/2-1)) * (1/Nz);

% Plot spectra
figure;
subplot(2,1,1);
plot(fz, fftshift(abs(Zf)), 'LineWidth', 1.5);
grid on;
title('Magnitude Spectrum of z(t)');
xlabel('Frequency (Hz)'); ylabel('|Z(\omega)|');

subplot(2,1,2);
plot(fz, fftshift(angle(Zf)), 'LineWidth', 1.5);
grid on;
title('Phase Spectrum of z(t)');
xlabel('Frequency (Hz)'); ylabel('∠Z(\omega)');

%A.4
z_time = conv(x, x);
xpad = [x zeros(1, N)];       % pad to length 200
Xpad = fft(xpad);
Zf_fd = Xpad .* Xpad;         % multiply in frequency
z_freq = ifft(Zf_fd);
t_z = 0:length(z_time)-1;
figure;
plot(t_z, z_time, 'LineWidth', 1.5); hold on;
plot(t_z, real(z_freq(1:199)), '--r', 'LineWidth', 1.5);
grid on;
legend('Time-domain convolution','Frequency-domain multiplication');
xlabel('t'); ylabel('z(t)');
title('Comparison of Time- and Frequency-Domain Computations');

%both of the results match. Doing the time domain convolution and frequency
%domain multiplication give the same waveform

%A.5
N = 100;

for PulseWidth = [5 10 25]

    x = [ones(1, PulseWidth), zeros(1, N-PulseWidth)];
    Xf = fft(x);
    f = (-(N/2):(N/2-1))*(1/N);

    figure;
    subplot(2,1,1);
    plot(f, fftshift(abs(Xf)), 'LineWidth', 1.5);
    grid on;
    title(['Magnitude Spectrum (PulseWidth = ', num2str(PulseWidth), ')']);
    xlabel('Frequency'); ylabel('|X(\omega)|');

    subplot(2,1,2);
    plot(f, fftshift(angle(Xf)), 'LineWidth', 1.5);
    grid on;
    title('Phase Spectrum');
    xlabel('Frequency'); ylabel('∠X(\omega)');
end

%width =5 the pulse is much narrower, with larger spacing and wider near the origin.
%width = 10 this is the orignal pulse
%width = 25 a much narrower part near the origin for the magnitude. The
%spacing is much less and the nulls are closer together

%this demonstrates the time frequency uncertainty principle where a narrow
%signal would produce a broader spectrum and vice versa for a wider signal.

%A.6
N = 100; PulseWidth = 10;
t = 0:N-1;
x = [ones(1, PulseWidth), zeros(1, N-PulseWidth)];

w_plus  = x .* exp( j*(pi/3)*t );
w_minus = x .* exp(-j*(pi/3)*t );
w_c     = x .* cos( (pi/3)*t );

plot_spectrum(w_plus,  'w_+(t)', N);
plot_spectrum(w_minus, 'w_-(t)', N);
plot_spectrum(w_c,     'w_c(t)', N);


%for w+(t) the magnitude spectrum is the same shape as |X(w)| with a shift
%to the right by pi/3

%for the w-(t) it has the same magntiude but shifted to the left by -pi/3

%for wc(t), we can use Eulers identity and find that there are 2 shifted
%copis of X(w) mirrored around 0.

%this is the frequency shifting (modulation property), which says
%thatmultiplying a signal by a complex exponential shifts the fourier
%spectrum.