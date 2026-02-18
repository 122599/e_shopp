import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;
  bool _isInitialized = false;

  UserProvider() {
    // Don't initialize Firebase Auth here - wait for app startup
  }

  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;
    _initAuthListener();
  }

  void _initAuthListener() {
    try {
      FirebaseAuth.instance.authStateChanges().listen((user) async {
        if (user == null) {
          _user = null;
        } else {
          await fetchUser();
        }
        notifyListeners();
      });
    } catch (e) {
      debugPrint('Firebase Auth not initialized yet: $e');
    }
  }

  UserModel? get getUser {
    return _user;
  }

  bool get isLoggedIn {
    return _user != null;
  }

  String get role {
    return _user?.role ?? 'guest';
  }

  Future<void> fetchUser() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      _user = null;
      notifyListeners();
      return;
    }

    try {
      final docSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        _user = UserModel.fromMap(
          currentUser.uid,
          docSnapshot.data() as Map<String, dynamic>,
        );
      } else {
        _user = UserModel(
          uid: currentUser.uid,
          username: currentUser.displayName ?? '',
          email: currentUser.email ?? '',
          role: 'user',
          userCart: [],
          userWish: [],
          userRecentlyViewed: [],
          userImage: '',
          createdAt: Timestamp.now(),
        );
      }
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching user: $e");
      rethrow;
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      final currentUser = userCredential.user;
      if (currentUser != null && !currentUser.emailVerified) {
        await FirebaseAuth.instance.signOut();
        return "Please verify your email before logging in.";
      }
      await fetchUser();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? "Login failed";
    } catch (e) {
      return e.toString();
    }
  }

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }

  bool get isAdmin => _user?.role == 'admin';
  bool get isRegularUser => _user?.role == 'user';

  Future<void> updateUserCart(List<String> cart) async {
    if (_user == null) return;
    _user = _user!.copyWith(userCart: cart);
    await FirebaseFirestore.instance.collection('users').doc(_user!.uid).update(
      {'userCart': cart},
    );
    notifyListeners();
  }

  Future<void> updateUserRecentlyViewed(List<String> recentlyViewed) async {
    if (_user == null) return;
    _user = _user!.copyWith(userRecentlyViewed: recentlyViewed);
    await FirebaseFirestore.instance.collection('users').doc(_user!.uid).update(
      {'userRecentlyViewed': recentlyViewed},
    );
    notifyListeners();
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    clearUser();
  }
}
