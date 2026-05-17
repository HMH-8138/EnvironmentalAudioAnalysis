%% Sound Classification Function
% Simple rule-based classifier that categorizes sounds into environmental types
% Can be extended with machine learning models for more accuracy

function sound_class = classify_sound(time_features, freq_features)
    % Extract key features
    rms = time_features.rms_energy;
    zcr = time_features.zcr;
    spectral_centroid = freq_features.spectral_centroid;
    crest_factor = time_features.crest_factor;
    
    % Classification logic based on acoustic properties
    % These thresholds are calibrated for typical environmental sounds
    
    % Traffic noise: high energy, low ZCR, mid-range spectral content
    if rms > 0.3 && zcr < 0.15 && spectral_centroid > 500 && spectral_centroid < 4000
        sound_class = 'Traffic Noise';
        return;
    end
    
    % Nature/Birds: moderate energy, moderate-high ZCR, high spectral centroid
    if zcr > 0.15 && spectral_centroid > 3000 && crest_factor < 10
        sound_class = 'Nature/Birds';
        return;
    end
    
    % Industrial/Machinery: high energy, low ZCR, low spectral centroid
    if rms > 0.2 && zcr < 0.1 && spectral_centroid < 1000
        sound_class = 'Industrial/Machinery';
        return;
    end
    
    % Wind/Rain: moderate energy, high ZCR, spread spectrum
    if zcr > 0.2 && rms < 0.2
        sound_class = 'Wind/Rain';
        return;
    end
    
    % Speech/Voice: moderate energy, high ZCR
    if zcr > 0.15 && rms > 0.1 && rms < 0.3
        sound_class = 'Speech/Voice';
        return;
    end
    
    % Impulsive sounds: high crest factor, high ZCR
    if crest_factor > 10
        sound_class = 'Impulsive Sound';
        return;
    end
    
    % Default classification
    sound_class = 'Unknown Environmental Sound';
    
end
