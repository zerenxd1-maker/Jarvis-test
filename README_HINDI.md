# ARYA AI – Codemagic Android Starter

## Is ZIP mein kya hai
- Native Kotlin Android starter app
- Android manifest with basic Internet, microphone, camera and notification declarations
- Gradle build configuration
- Codemagic workflow for Mac M2, Java 17 and Android SDK 35
- Lightweight `gradlew` bootstrap script (downloads Gradle 8.9 in Codemagic)
- Basic futuristic ARYA home screen
- Starter buttons for voice, camera, smart actions and emotions

## Mobile se APK kaise banaye
1. ZIP ko phone par download karke extract karo.
2. GitHub par `Jarvis-test` repository kholo.
3. ZIP ke andar ke saare files/folders repository ke root mein upload karo. `codemagic.yaml` root par hona chahiye.
4. GitHub par commit changes karo.
5. Codemagic mein GitHub se sign in karke repository connect karo.
6. Workflow `arya_android` select karke build start karo.
7. Build successful hone par Artifacts se `app-debug.apk` download karo.

## Important build notes
- Workflow Mac M2, Java 17, Android Gradle Plugin 8.7.3, Gradle 8.9 aur compile SDK 35 use karta hai.
- `gradlew` wrapper JAR par depend nahi karta; Gradle 8.9 distribution download karke run karta hai. Build machine ko internet chahiye.
- Ye starter project buildable foundation hai, complete assistant nahi. Gemini/OpenRouter chat, Vosk wake-word listener, actual TTS provider, CameraX live vision, overlay service, lock-screen actions, multi-device backend, persistent memory aur automated task execution ko alag implementation aur testing chahiye.
- API keys APK, GitHub ya JSON assets mein mat daalo. Secure backend environment variables use karo.
- Android permission declarations ka matlab feature automatically ready hona nahi hai. Runtime permission aur feature code bhi zaroori hain.
- Lock screen par Android security restrictions apply hoti hain. Camera, private data aur sensitive actions ke liye unlock/confirmation lag sakta hai.
- `app-debug.apk` testing ke liye hai. Public distribution ke liye release signing configuration aur testing chahiye.

## Project identity
- App name: ARYA AI
- Package: com.arya.ai
- Minimum Android: API 23
- Target/Compile SDK: 35
- Language: Kotlin
