%% Environmental Audio Analysis - Main Script
% This script analyzes environmental sounds and classifies them based on acoustic features
% Useful for urban sound monitoring, wildlife tracking, and environmental assessments
% Original author: Student Project
% Last modified: May 2026

clear all; close all; clc;

% Add function paths
addpath(genpath(pwd));

%% Configuration
config.sample_rate = 44100; % Standard audio sample rate in Hz
config.frame_length = 2048; % Number of samples per frame for FFT
config.hop_length = 512; % Number of samples between frames
config.n_mfcc = 13; % Number of Mel-Frequency Cepstral Coefficients to extract

fprintf('=== Environmental Audio Analysis System ===\n');
fprintf('Loading configuration and initializing analysis tools...\n\n');

%% Load Audio File
% User can either load a sample sound or record new audio
audio_file = 'sample_environmental_sound.wav'; % Change this to your audio file path

% Check if sample file exists, otherwise create a synthetic one for testing
if ~isfile(audio_file)
    fprintf('Creating synthetic audio sample for demonstration...\n');
    create_sample_audio(audio_file, config.sample_rate);
end

% Read the audio file
[audio_signal, fs] = audioread(audio_file);

% Convert stereo to mono if necessary
if size(audio_signal, 2) > 1
    audio_signal = mean(audio_signal, 2);
end

fprintf('Audio loaded successfully\n');
fprintf('Sample rate: %d Hz\n', fs);
fprintf('Duration: %.2f seconds\n', length(audio_signal)/fs);
fprintf('Audio samples: %d\n\n', length(audio_signal));

%% Extract Acoustic Features
fprintf('Extracting acoustic features...\n');

% Time-domain features
time_features = extract_time_domain_features(audio_signal, fs);

% Frequency-domain features using FFT
freq_features = extract_frequency_features(audio_signal, fs, config.frame_length, config.hop_length);

% MFCC (Mel-Frequency Cepstral Coefficients) - commonly used in audio classification
mfcc_features = extract_mfcc_features(audio_signal, fs, config);

fprintf('Features extracted successfully\n\n');

%% Display Analysis Results
fprintf('=== Acoustic Features Summary ===\n');
fprintf('RMS Energy: %.4f\n', time_features.rms_energy);
fprintf('Zero Crossing Rate: %.4f\n', time_features.zcr);
fprintf('Spectral Centroid: %.2f Hz\n', freq_features.spectral_centroid);
fprintf('Spectral Rolloff: %.2f Hz\n', freq_features.spectral_rolloff);
fprintf('MFCC Mean: %.4f\n\n', mean(mfcc_features, 2));

%% Sound Classification (Simple Rule-based Classifier)
fprintf('Classifying sound type...\n');
sound_class = classify_sound(time_features, freq_features);
fprintf('Detected sound class: %s\n\n', sound_class);

%% Visualization
fprintf('Generating visualizations...\n');

figure('Position', [100, 100, 1200, 900]);

% Plot 1: Waveform
subplot(3, 2, 1);
time_axis = (0:length(audio_signal)-1) / fs;
plot(time_axis, audio_signal, 'LineWidth', 0.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Audio Waveform');
grid on;

% Plot 2: Spectrogram
subplot(3, 2, 2);
spectrogram(audio_signal, config.frame_length, config.frame_length-config.hop_length, config.frame_length, fs, 'yaxis');
title('Spectrogram');
colorbar off;

% Plot 3: FFT Spectrum
subplot(3, 2, 3);
plot_fft_spectrum(audio_signal, fs);
title('Frequency Spectrum (FFT)');
grid on;

% Plot 4: MFCC Features
subplot(3, 2, 4);
imagesc(mfcc_features);
set(gca, 'YDir', 'normal');
colorbar;
xlabel('Time Frame');
ylabel('MFCC Coefficient');
title('MFCC Features Over Time');

% Plot 5: Energy Contour
subplot(3, 2, 5);
frame_times = (0:length(freq_features.energy)-1) * config.hop_length / fs;
plot(frame_times, freq_features.energy, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Energy (dB)');
title('Energy Contour');
grid on;

% Plot 6: Feature Summary
subplot(3, 2, 6);
axis off;
summary_text = sprintf(['Sound Classification Results\n' ...
    '==========================\n' ...
    'Sound Type: %s\n' ...
    'RMS Energy: %.4f\n' ...
    'Spectral Centroid: %.1f Hz\n' ...
    'Zero Crossing Rate: %.4f\n' ...
    'Dominant Frequency: %.1f Hz'], ...
    sound_class, time_features.rms_energy, freq_features.spectral_centroid, ...
    time_features.zcr, freq_features.dominant_frequency);
text(0.1, 0.5, summary_text, 'FontSize', 11, 'FontFamily', 'monospaced', 'VerticalAlignment', 'middle');

sgtitle('Environmental Audio Analysis Dashboard');

fprintf('Analysis complete!\n\n');

%% Save Results
results_filename = sprintf('audio_analysis_results_%s.mat', datestr(now, 'yyyymmdd_HHMMSS'));
save(results_filename, 'time_features', 'freq_features', 'mfcc_features', 'sound_class', 'config');
fprintf('Results saved to: %s\n', results_filename);
