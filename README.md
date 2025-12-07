# 🎯 Sales Bets

> **FanDuel for Business Challenges** - Where you can win, but never lose!

A revolutionary Flutter betting platform that lets users place bets on business teams achieving their goals, with a unique twist: **you can only gain credits, never lose them!**

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.0+-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Status-Production_Ready-success?style=for-the-badge" alt="Status">
</p>

---

## ✨ Features

### 🏠 Core Features
- **📊 Live Events Dashboard** - Track ongoing business challenges in real-time
- **💰 No-Loss Betting** - Place bets with credits that can only increase, never decrease
- **👥 Team Profiles** - Follow teams, view stats, and track performance
- **📺 Live Streaming** - Watch teams achieve their goals with real-time chat
- **🏆 Achievements System** - Unlock badges and earn bonus credits
- **💳 Digital Wallet** - Manage your credits with full transaction history

### 🔥 Advanced Features
- **🔔 Push Notifications** - Get notified about live streams and team updates
- **💬 Real-time Chat** - Engage with other users during live events
- **🌓 Dark/Light Mode** - Beautiful themes for any preference
- **📈 Leaderboards** - See top teams and their achievements
- **🎨 Modern UI** - Sleek design with smooth animations

---

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (2.17+)
- Firebase account
- Android Studio / VS Code
- Android device or emulator

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/salesbet.git
cd salesbet
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure Firebase**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Download `google-services.json` and place it in `android/app/`
   - Follow the detailed setup in [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

4. **Set up Firestore**
   - Apply security rules from [FIRESTORE_RULES.md](FIRESTORE_RULES.md)
   - Create indexes from [FIRESTORE_INDEXES.md](FIRESTORE_INDEXES.md)
   - Add sample data using [ADD_SAMPLE_DATA.md](ADD_SAMPLE_DATA.md)

5. **Run the app**
```bash
flutter run
```

---

## 📱 Screenshots

### Onboarding & Authentication
Beautiful onboarding flow explaining the "win but never lose" concept with smooth animations.

### Home Dashboard
Live events with real-time progress tracking, odds display, and quick betting access.

### Teams & Profiles
Team cards with performance stats, follow functionality, and detailed achievement history.

### Live Streaming
Immersive live stream viewer with real-time chat and viewer count.

### Betting Interface
Elegant betting screen with credit slider, odds calculator, and instant bet placement.

### Wallet & Achievements
Track your credits, transaction history, and unlock achievements for rewards.

---

## 🏗️ Architecture

### Project Structure
```
lib/
├── config/          # App configuration and themes
├── models/          # Data models (User, Team, Event, Bet, etc.)
├── providers/       # State management (Provider)
├── screens/         # UI screens
│   ├── auth/        # Login, Signup, Onboarding
│   ├── home/        # Dashboard
│   ├── teams/       # Team list and details
│   ├── betting/     # Betting interface
│   ├── streaming/   # Live stream viewer
│   ├── wallet/      # Wallet and transactions
│   └── profile/     # User profile
├── services/        # Backend services
│   ├── auth_service.dart
│   ├── firestore_service.dart
│   ├── wallet_service.dart
│   └── notification_service.dart
├── utils/           # Utilities and helpers
└── widgets/         # Reusable widgets
```

### Tech Stack
- **Frontend**: Flutter, Dart
- **State Management**: Provider
- **Backend**: Firebase (Auth, Firestore, Storage, FCM)
- **UI Components**: Material Design 3
- **Animations**: flutter_animate, Lottie
- **Video**: video_player
- **Notifications**: firebase_messaging, flutter_local_notifications

---

## 🎮 How It Works

### The "Win But Never Lose" System

1. **Sign Up** - Get 1000 free credits to start
2. **Browse Events** - Find business challenges you believe in
3. **Place Bets** - Stake credits on teams (10-500 credits per bet)
4. **Watch Live** - Follow progress through live streams
5. **Win Rewards** - Earn credits when teams succeed
6. **Never Lose** - Your staked credits are always safe!

### Example Flow
```
User has: 1000 credits
↓
Places bet: 100 credits on Team Alpha (2.0x odds)
↓
User still has: 1000 credits (no deduction!)
↓
Team Alpha succeeds!
↓
User receives: 200 credits (100 × 2.0)
↓
User now has: 1200 credits 🎉
```

---

## 🔧 Configuration

### Firebase Setup
See [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed Firebase configuration.

### Environment Variables
No environment variables needed - all configuration is done through Firebase.

### Firestore Collections
- `users` - User profiles and credits
- `teams` - Team information and stats
- `events` - Business challenges and milestones
- `bets` - User bet history
- `streams` - Live stream metadata
- `transactions` - Credit transaction history
- `chat` - Real-time chat messages

---

## 🎯 Key Features Explained

### No-Loss Betting Mechanic
Unlike traditional betting platforms, Sales Bets ensures users **never lose their staked credits**:
- Credits are not deducted when placing bets
- Only winning bets add credits to your balance
- Encourages risk-free participation
- Builds user confidence and engagement

### Achievement System
Unlock achievements to earn bonus credits:
- 🎯 **First Bet** - Place your first bet (+50 credits)
- 🏆 **First Victory** - Win your first bet (+100 credits)
- 🔥 **Winning Streak** - Win 10 bets (+500 credits)
- ⭐ **Team Supporter** - Follow your first team (+25 credits)
- 📺 **Stream Viewer** - Watch your first live stream (+50 credits)
- 💎 **Big Winner** - Win 1000+ credits in a single bet (+250 credits)

### Real-time Features
- **Live Events** - Event progress updates in real-time
- **Live Streams** - Watch teams achieve milestones
- **Live Chat** - Engage with community during streams
- **Live Notifications** - Instant alerts for important updates

---

## 📚 Documentation

- [Quick Start Guide](QUICK_START.md)
- [Firebase Setup](FIREBASE_SETUP.md)
- [Firestore Rules](FIRESTORE_RULES.md)
- [Firestore Indexes](FIRESTORE_INDEXES.md)
- [Add Sample Data](ADD_SAMPLE_DATA.md)
- [Feature Checklist](FEATURE_CHECKLIST.md)

---

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Test Coverage
- Authentication flow
- Betting workflow
- Wallet operations
- Real-time updates
- Firebase integration

---

## 🚢 Deployment

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Firebase Hosting (Web)
```bash
flutter build web
firebase deploy
```

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Inspired by [salesbets.com](https://salesbets.com)
- Built with [Flutter](https://flutter.dev)
- Powered by [Firebase](https://firebase.google.com)

---

## 📞 Support

For support, email support@salesbets.com or join our Discord community.

---

## 🎉 Status

**Production Ready** - 93% Feature Complete (25/27 features)

### What's Working
✅ Authentication (Email + Google)  
✅ Home Dashboard with Events  
✅ Teams & Profiles  
✅ Live Streaming with Chat  
✅ No-Loss Betting System  
✅ Digital Wallet  
✅ Achievements  
✅ Push Notifications  
✅ Dark/Light Mode  

### Future Enhancements
- Admin panel for event management
- Social sharing for streams
- Advanced analytics dashboard
- Profile photo uploads
- Team search functionality

---

<p align="center">
  Made with ❤️ using Flutter
</p>

<p align="center">
  <a href="#-sales-bets">Back to top</a>
</p>
