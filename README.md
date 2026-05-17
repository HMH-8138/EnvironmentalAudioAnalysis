# Environmental Audio Analysis - MATLAB Project

A comprehensive MATLAB toolkit for analyzing and classifying environmental sounds using acoustic signal processing techniques.

## Project Overview

This project implements a complete audio analysis pipeline that can:
- Extract multiple acoustic features from audio files
- Classify environmental sounds into categories
- Visualize audio characteristics in time and frequency domains
- Generate MFCCs (Mel-Frequency Cepstral Coefficients) for machine learning applications

## Features

### 1. **Time-Domain Analysis**
- RMS (Root Mean Square) Energy
- Zero Crossing Rate (ZCR)
- Peak Amplitude
- Crest Factor
- Signal Variance

### 2. **Frequency-Domain Analysis**
- Fast Fourier Transform (FFT) spectrum
- Spectral Centroid (center of mass of frequency spectrum)
- Spectral Rolloff (frequency threshold containing 85% of energy)
- Dominant Frequency Detection
- Energy contour over time

### 3. **Advanced Features**
- MFCC (Mel-Frequency Cepstral Coefficients) extraction
- Mel-scaled filterbank processing
- Short-Time Fourier Transform (STFT) analysis

### 4. **Sound Classification**
Rule-based classifier that identifies:
- Traffic Noise
- Nature/Birds
- Industrial/Machinery
- Wind/Rain
- Speech/Voice
- Impulsive Sounds

### 5. **Visualization**
- Waveform display
- Spectrogram generation
- FFT magnitude spectrum
- MFCC feature heatmap
- Energy contour plots

## Project Structure

```
EnvironmentalAudioAnalysis/
├── main_audio_analyzer.m              # Main entry point
├── extract_time_domain_features.m     # Time-domain analysis
├── extract_frequency_features.m       # Frequency-domain analysis
├── extract_mfcc_features.m           # MFCC extraction
├── classify_sound.m                   # Sound classification logic
├── create_sample_audio.m              # Synthetic audio generation
├── plot_fft_spectrum.m                # Visualization helper
└── README.md                          # This file
```

## Usage

### Basic Usage

1. **Open MATLAB** and navigate to the project directory

2. **Run the main script:**
```matlab
main_audio_analyzer
```

3. **Provide an audio file** or let the system generate a synthetic sample

4. **View results:**
   - Console output with feature values
   - Sound classification
   - Generated plots and visualizations
   - Saved MATLAB data file with all analysis results

### Using Your Own Audio

Modify line in `main_audio_analyzer.m`:
```matlab
audio_file = 'your_audio_file.wav';
```

Supported formats: WAV, MP3, FLAC, and other formats supported by `audioread()`

### Configuration

Adjust analysis parameters in the Configuration section:
```matlab
config.sample_rate = 44100;    % Audio sample rate (Hz)
config.frame_length = 2048;    % FFT frame size
config.hop_length = 512;       % Frame hop size
config.n_mfcc = 13;           % Number of MFCC coefficients
```

## Technical Details

### Acoustic Features Explained

**RMS Energy**: Measures overall loudness of the signal. Higher values indicate louder sounds.

**Zero Crossing Rate (ZCR)**: Counts how frequently the signal changes sign. High ZCR typically indicates noise or fricative sounds, while low ZCR suggests more harmonic content.

**Spectral Centroid**: The "center of mass" of the frequency spectrum. Lower values indicate bass-heavy sounds, while higher values indicate treble-dominant content.

**Spectral Rolloff**: The frequency below which 85% of the signal's power is concentrated. Used to distinguish voiced speech from unvoiced sounds.

**MFCC (Mel-Frequency Cepstral Coefficients)**: Mimics human auditory perception by emphasizing lower frequencies more than higher ones. Widely used in speech recognition and audio classification tasks.

## Applications

- **Urban Sound Monitoring**: Classify and monitor city noise patterns
- **Wildlife Acoustic Monitoring**: Identify animal species from recordings
- **Occupational Safety**: Detect hazardous noise levels in industrial environments
- **Environmental Research**: Analyze natural soundscapes
- **Audio Event Detection**: Identify specific events in continuous recordings

## Future Enhancements

- Machine learning classifier (SVM, Random Forest, Neural Networks)
- Real-time audio stream processing
- Multi-label classification support
- Audio preprocessing (noise reduction, filtering)
- Spectrogram-based visualization improvements
- Statistical analysis and reporting

## Requirements

- MATLAB R2015a or later
- Signal Processing Toolbox (optional, but recommended)
- No external dependencies for core functionality

## Notes

- The system creates synthetic audio if no file is provided for testing
- Classification accuracy depends on the acoustic characteristics of the sound
- Fine-tune thresholds in `classify_sound.m` for specific applications
- All analysis results are saved with timestamp for future reference

## Author Notes

This project was developed as an educational tool for learning audio signal processing in MATLAB. The modular structure makes it easy to extend with additional features or machine learning classifiers.

---

*Last Updated: May 2026*
