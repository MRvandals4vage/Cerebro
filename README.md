
⸻

Cerebro

Emotion Pattern Detection and Personal Resilience Analysis
Swift Student Challenge Submission

⸻

Overview

Cerebro is a privacy-first emotional intelligence application that transforms reflective journaling into structured, actionable insight.

While most journaling tools focus on recording emotions, Cerebro focuses on understanding them. By analyzing natural language entries on-device, the app converts qualitative reflections into measurable emotional metrics, detects behavioral patterns, and visualizes resilience trends over time.

All processing is performed locally using Apple frameworks. No user data is transmitted to external servers.

⸻

Problem Statement

Many individuals struggle not because they experience emotions, but because they lack clarity around the causes and patterns behind them.

Emotional fluctuations often feel unpredictable and uncontrollable. Without measurable insight, it becomes difficult to identify triggers, measure improvement, or build resilience intentionally.

Cerebro addresses this gap by:
	•	Converting journal entries into structured emotional data
	•	Identifying recurring mood patterns
	•	Measuring recovery speed after negative states
	•	Visualizing long-term emotional trends

⸻

Core Features

On-Device Sentiment Analysis
	•	Built using Apple’s NaturalLanguage framework
	•	Hybrid neural and lexicon-based scoring system
	•	Sentiment normalized to a 0–100 scale
	•	Fully offline processing
	•	Privacy-preserving by design

The sentiment engine fuses neural paragraph-level scoring with rule-based token weighting, including negation handling, intensifiers, and distortion detection.

⸻

Emotional Trend Visualization
	•	Weekly emotional trend graph (normalized 0–1 scale for visualization)
	•	Automatic trend classification: Improving, Declining, Stable
	•	Volatility measurement using variance analysis

⸻

Emotional Pattern Detection

Cerebro identifies higher-level behavioral signals:
	•	Most common mood within the current week
	•	Most positive day
	•	Most difficult day
	•	Average recovery lag after negative emotional states
	•	Current reflection streak

Recovery lag is computed by detecting transitions from low-score entries to positive-score entries and measuring elapsed time between them.

⸻

Resilience Index

The Resilience Index is a composite metric derived from:
	•	Average emotional score
	•	Positivity ratio
	•	Stability score (variance normalization)
	•	Recovery momentum

This index is designed to measure emotional regulation rather than momentary mood.

⸻

Technical Architecture

Frameworks
	•	SwiftUI
	•	NaturalLanguage
	•	Foundation

Design Principles
	•	MVVM architecture
	•	ObservableObject state management
	•	Local persistence via custom storage layer
	•	Strong separation between sentiment engine and UI layer

Data Model
	•	JournalEntry
	•	MoodPoint
	•	SentimentResult

⸻

Accessibility Considerations

Accessibility was integrated into the design through:
	•	Clear typographic hierarchy
	•	High-contrast color combinations
	•	Semantic labels for interactive elements
	•	Structured layout for screen reader compatibility

The interface prioritizes readability and clarity over decorative complexity.

⸻

Privacy

Cerebro processes all user input locally.
No cloud services, third-party APIs, or remote data storage are used.

User reflections remain entirely on the device.

⸻

Future Improvements
	•	Long-term behavioral clustering
	•	Contextual trigger detection
	•	Exportable emotional reports
	•	Adaptive reflection prompts based on historical patterns

⸻

Author

Ishaan Upponi
Swift Student Challenge Submission
Year: 2026

