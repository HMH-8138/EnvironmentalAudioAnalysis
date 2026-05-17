%% Extract Frequency-Domain Features
% Uses FFT and Short-Time Fourier Transform to analyze frequency characteristics
% These features are more robust for sound classification tasks

function freq_features = extract_frequency_features(audio_signal, fs, frame_length, hop_length)
    % Normalize signal
    audio_signal = audio_signal / (max(abs(audio_signal)) + eps);
    
    % Number of frames
    num_frames = floor((length(audio_signal) - frame_length) / hop_length) + 1;
    
    % Initialize feature storage
    freq_features.spectral_centroids = zeros(num_frames, 1);
    freq_features.spectral_rolloffs = zeros(num_frames, 1);
    freq_features.energy = zeros(num_frames, 1);
    
    % Hann window for reducing spectral leakage
    window = hann(frame_length);
    
    % Frequency vector
    freqs = linspace(0, fs/2, frame_length/2 + 1);
    
    % Process each frame
    for i = 1:num_frames
        start_idx = (i-1) * hop_length + 1;
        end_idx = start_idx + frame_length - 1;
        
        % Extract frame and apply window
        frame = audio_signal(start_idx:end_idx) .* window;
        
        % FFT computation
        fft_result = abs(fft(frame, frame_length));
        magnitude = fft_result(1:frame_length/2 + 1);
        
        % Normalize magnitude spectrum
        magnitude = magnitude / (sum(magnitude) + eps);
        
        % Spectral Centroid - center of mass of the spectrum
        % Indicates where most of the energy is concentrated
        freq_features.spectral_centroids(i) = sum(freqs .* magnitude') / sum(magnitude + eps);
        
        % Spectral Rolloff - frequency below which 85% of energy is concentrated
        cumsum_magnitude = cumsum(magnitude);
        rolloff_idx = find(cumsum_magnitude >= 0.85 * cumsum_magnitude(end), 1);
        if isempty(rolloff_idx)
            rolloff_idx = length(freqs);
        end
        freq_features.spectral_rolloffs(i) = freqs(rolloff_idx);
        
        % Frame energy
        freq_features.energy(i) = 10 * log10(sum(magnitude.^2) + eps);
    end
    
    % Compute overall statistics
    freq_features.spectral_centroid = mean(freq_features.spectral_centroids);
    freq_features.spectral_rolloff = mean(freq_features.spectral_rolloffs);
    
    % Find dominant frequency
    [~, dominant_idx] = max(abs(fft(audio_signal, length(audio_signal))));
    freq_features.dominant_frequency = (dominant_idx - 1) * fs / length(audio_signal);
    
end
