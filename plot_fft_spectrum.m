%% Plotting helper function for FFT spectrum
% Creates a clean visualization of frequency domain

function plot_fft_spectrum(audio_signal, fs)
    % Compute FFT
    N = length(audio_signal);
    fft_result = abs(fft(audio_signal, N));
    
    % Frequency vector
    freqs = linspace(0, fs, N);
    
    % Plot only positive frequencies up to Nyquist
    plot(freqs(1:N/2), fft_result(1:N/2), 'LineWidth', 1.5);
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');
    xlim([0 fs/2]);
    grid on;
    
end
