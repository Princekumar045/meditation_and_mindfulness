## Audio Assets for Meditation & Yoga App

### ✅ Available Files (Working)
- `morning_meditation.mp3` (7.5 MB) - Morning meditation session
- `deep_meditation.mp3` (21.6 MB) - Deep relaxation session
- `sleep_meditation.mp3` (29.5 MB) - Sleep meditation session
- `stressRelief_meditation.mp3` (14.6 MB) - Stress relief session

### ⚠️ Missing/Empty Files
The following Cat-Cow yoga audio files are currently **0 bytes (empty)** and have been disabled:
- ~~`cat_cow_intro.mp3`~~ - Commented out in pubspec.yaml
- ~~`cat_cow_loop.mp3`~~ - Commented out in pubspec.yaml
- ~~`cat_cow_outro.mp3`~~ - Commented out in pubspec.yaml

**Note**: The app will work fine without these files. Yoga sessions will run with visual cues and timer only.

### 🔧 To Add Yoga Audio (Optional)
1. Record or obtain valid MP3 files for Cat-Cow poses
2. Replace the empty files with actual audio content
3. Uncomment the lines in `pubspec.yaml`:
   ```yaml
   - assets/audio/cat_cow_intro.mp3
   - assets/audio/cat_cow_loop.mp3
   - assets/audio/cat_cow_outro.mp3
   ```
4. Run `flutter pub get` to update assets

### 📝 Audio Guidelines
- Format: MP3
- Quality: 128kbps or higher recommended
- Size: Keep under 30MB per file for mobile optimization
- Content: Guided meditation instructions, ambient music, or breath cues