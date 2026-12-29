[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000854-blue)](https://doi.org/10.82901/nemar.nm000854)

# Learning States (Varandas et al., 2025): frontal fNIRS during a digital lesson

Raw functional near-infrared spectroscopy (fNIRS) recordings from 18 participant folders of the public "Learning States" release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). Please cite the original release and paper.

**Before use:** sub-01 and sub-17 hold the same recording. See "Duplicate recording in the source".

## Overview

- 18 participants, 18 SNIRF recordings (one per participant), no sessions.
- 4 channels per recording: raw light intensity at 660 and 860 nm for two sensors (AF7 and AF8).
- Sampling rate 100 Hz; 10.069 h in total, counting the duplicated recording twice.

## Source

- Record: "Learning States", https://figshare.com/articles/dataset/Learning_States/28194431/1
- Dataset DOI: https://doi.org/10.6084/m9.figshare.28194431.v1 (version 1, 2025)
- Creators: Rui Varandas, Inês Silveira, Hugo Gamboa
- Licence stated by the source: CC-BY-4.0. This dataset is distributed under the same licence (see `LICENSE`).
- Paper: "Cognitive Lab: A dataset of biosignals and HCI features for cognitive process investigation", https://doi.org/10.1016/j.cmpb.2025.108863. This release is Dataset 3 of the paper.

## What was converted

Only the fNIRS signal files were converted, one per participant (18 files). The following stay at the source and are not included:

- EEG, ECG, EDA, respiration, accelerometer and push-button data;
- keyboard, mouse and screenshot data;
- questionnaires (initial status and final survey);
- the self-reported learning-state labels.

No other signal is embedded in the SNIRF files.

## Task

Participants worked through a lesson on the electrocardiogram in a Jupyter Notebook. The lesson had open-ended questions that asked them to recall and apply what they had read. Text and images were blurred until the participant moved the mouse over them, so that reading could be tracked.

After the session, participants watched a video of their screen, face and signals and labelled their own state as neutral, interest/flow, surprise, boredom, distraction, confusion, eureka or frustration.

The BIDS task label is `learningstates`.

## Events

No condition labels or event markers are kept, and there are no events.tsv files. The learning-state labels and push-button files are at the source. Time in the SNIRF files is the sample index divided by 100 Hz.

## Duplicate recording in the source

The source files `D3_S1_fNIRS.txt` and `D3_S17_fNIRS.txt` are identical (same MD5 checksum on figshare). sub-01 and sub-17 therefore hold the same data, and the 18 recordings contain 17 distinct signals. The source does not say which participant the signal belongs to. Leave out both, or keep only one, in any analysis across participants.

## Participants

- The source record reports 18 volunteers, 13 of them female, aged 18 to 28 (mean 21.7, SD 3.2), all right-handed.
- `participants.tsv` gives sex from the source participant file: 12 F, 4 M and 2 n/a (unknown in that file). Ages are given only as the summary above.

## Ethics

The source record states: "Written informed consent was obtained before participating and all Ethical Procedures approved by the Ethics Committee of NOVA University of Lisbon were thoroughly followed."

## Recording details

| Item | Value | Basis |
|---|---|---|
| Device | PLUX biosignalsplux, two fNIRS sensors | source record |
| Sampling rate | 100 Hz | source record |
| Wavelengths | 660 and 860 nm | paper; manufacturer datasheet |
| Source-detector distance | 2 cm | paper |
| Placement | around F7 and F8 (record); columns named AF7 and AF8 (files) | source record and file headers |
| Signal unit | n/a | not stated by the source |

The record and the file headers name different positions. The column names were kept.

## Conversion

- Values were not filtered, resampled, cropped or rescaled. Each SNIRF file was read back and compared with its source file: samples and channel list were equal.
- Participant labels follow the numbers in the source file names.
- The release has no optode positions. `optodes.tsv` lists the optodes with n/a coordinates, and the SNIRF probe stores NaN.

## File organization

- `sub-<label>/nirs/`: recording (`_nirs.snirf`), sidecar (`_nirs.json`), channels, optodes and coordinate system.
- `derivatives/neuralreport/`: automated signal-quality report (`report.html`, `summary.json`).
