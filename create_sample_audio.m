%% Helper function to create sample audio for testing
% Generates synthetic environmental sounds without needing external audio files

function create_sample_audio(output_filename, sample_rate)
    % Duration of sample
    duration = 5; % seconds
    t = linspace(0, duration, sample_rate * duration)';
    
    % Create a composite environmental sound
    % Mix of different frequency components to simulate real environmental audio
    
    % Low frequency rumble (traffic-like)
    rumble = 0.3 * sin(2*pi*80*t) .* exp(-t/3);
    
    % Mid frequency content (machinery-like)
    machinery = 0.2 * sin(2*pi*400*t) .* (0.5 + 0.5*sin(2*pi*0.5*t));
    
    % High frequency noise (wind-like)
    noise = 0.15 * randn(length(t), 1);
    noise = filter(ones(100,1)/100, 1, noise); % Smooth the noise
    
    % Occasional impulses (impact-like)
    impulses = zeros(length(t), 1);
    impulse_times = round(linspace(1, length(t), 8));
    for idx = impulse_times
        if idx + 200 <= length(t)
            impulses(idx:idx+200) = impulses(idx:idx+200) + 0.4 * exp(-linspace(0, 3, 201))' .* sin(2*pi*2000*linspace(0, 0.01, 201))';
        end
    end
    
    % Combine all components
    combined_signal = rumble + machinery + noise + impulses;
    
    % Normalize to prevent clipping
    combined_signal = combined_signal / (max(abs(combined_signal)) + eps);
    combined_signal = 0.8 * combined_signal; % Reduce amplitude slightly
    
    % Write to WAV file
    audiowrite(output_filename, combined_signal, sample_rate);
    fprintf('Sample audio created: %s\n', output_filename);
    
end
