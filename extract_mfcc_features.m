%% Extract MFCC Features (Mel-Frequency Cepstral Coefficients)
% MFCC is widely used in audio classification because it mimics how humans perceive sound
% Uses mel scale which gives more weight to lower frequencies

function mfcc_features = extract_mfcc_features(audio_signal, fs, config)
    % Normalize audio signal
    audio_signal = audio_signal / (max(abs(audio_signal)) + eps);
    
    % Frame parameters
    frame_length = config.frame_length;
    hop_length = config.hop_length;
    n_mfcc = config.n_mfcc;
    
    % Number of frames
    num_frames = floor((length(audio_signal) - frame_length) / hop_length) + 1;
    
    % Initialize MFCC matrix
    mfcc_features = zeros(n_mfcc, num_frames);
    
    % Mel filter bank parameters
    n_mels = 40; % Number of mel bands
    f_min = 0;
    f_max = fs / 2;
    
    % Create mel-scaled filter bank
    mel_banks = create_mel_filterbank(n_mels, frame_length, fs, f_min, f_max);
    
    % Hann window
    window = hann(frame_length);
    
    % DCT matrix for converting to cepstral coefficients
    dct_matrix = dct(eye(n_mels));
    
    % Process each frame
    for i = 1:num_frames
        start_idx = (i-1) * hop_length + 1;
        end_idx = min(start_idx + frame_length - 1, length(audio_signal));
        
        % Handle edge frames
        if end_idx - start_idx + 1 < frame_length
            frame = [audio_signal(start_idx:end_idx); zeros(frame_length - (end_idx - start_idx + 1), 1)];
        else
            frame = audio_signal(start_idx:end_idx);
        end
        
        % Apply window and compute magnitude spectrum
        frame = frame .* window;
        magnitude_spectrum = abs(fft(frame, frame_length));
        magnitude_spectrum = magnitude_spectrum(1:frame_length/2 + 1).^2;
        
        % Apply mel filter bank
        mel_spectrum = mel_banks * magnitude_spectrum;
        
        % Log scaling (avoid log(0))
        mel_spectrum = log(mel_spectrum + eps);
        
        % Apply DCT to get MFCCs
        mfcc_coeffs = dct_matrix * mel_spectrum;
        mfcc_features(:, i) = mfcc_coeffs(1:n_mfcc);
    end
    
end

%% Helper function: Create Mel Filterbank
function mel_banks = create_mel_filterbank(n_mels, n_fft, fs, f_min, f_max)
    % Convert Hz to mel scale
    f_min_mel = hz2mel(f_min);
    f_max_mel = hz2mel(f_max);
    
    % Linearly spaced mel points
    mel_points = linspace(f_min_mel, f_max_mel, n_mels + 2);
    
    % Convert back to Hz
    hz_points = mel2hz(mel_points);
    
    % FFT bin indices
    bin_points = round(hz_points / (fs / 2) * (n_fft / 2));
    
    % Create triangular filters
    mel_banks = zeros(n_mels, n_fft/2 + 1);
    
    for m = 1:n_mels
        f_left = bin_points(m);
        f_center = bin_points(m + 1);
        f_right = bin_points(m + 2);
        
        % Left slope of triangle
        left_slope = zeros(1, n_fft/2 + 1);
        for k = f_left:f_center
            left_slope(k + 1) = (k - f_left) / (f_center - f_left + eps);
        end
        
        % Right slope of triangle
        right_slope = zeros(1, n_fft/2 + 1);
        for k = f_center:f_right
            right_slope(k + 1) = (f_right - k) / (f_right - f_center + eps);
        end
        
        % Combine into triangular filter
        mel_banks(m, :) = left_slope + right_slope;
    end
    
end

%% Hz to Mel conversion
function mel = hz2mel(hz)
    mel = 2595 * log10(1 + hz / 700);
end

%% Mel to Hz conversion
function hz = mel2hz(mel)
    hz = 700 * (10.^(mel / 2595) - 1);
end
