%% Extract Time-Domain Features
% These features are calculated directly from the audio signal without frequency analysis
% Useful for quick assessment and quick classifiers

function time_features = extract_time_domain_features(audio_signal, fs)
    % Ensure audio is a column vector
    audio_signal = audio_signal(:);
    
    % RMS (Root Mean Square) Energy - measures loudness
    time_features.rms_energy = sqrt(mean(audio_signal.^2));
    
    % Zero Crossing Rate - how often signal changes sign
    % High ZCR often indicates noise or unvoiced speech
    zero_crossings = sum(abs(diff(sign(audio_signal)))) / 2;
    time_features.zcr = zero_crossings / length(audio_signal);
    
    % Peak amplitude
    time_features.peak_amplitude = max(abs(audio_signal));
    
    % Crest factor - ratio of peak to RMS (high = impulsive sounds)
    time_features.crest_factor = time_features.peak_amplitude / (time_features.rms_energy + eps);
    
    % Average absolute deviation
    time_features.aad = mean(abs(audio_signal - mean(audio_signal)));
    
    % Variance of the signal
    time_features.variance = var(audio_signal);
    
end
