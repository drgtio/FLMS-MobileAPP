---
name: Auth Flow
description: Login hook point and token persistence pattern for post-login side effects
type: project
---

Login success is handled in LoginScreen._handleLoginNavigation() — a listener on viewModel.loginState ValueNotifier. When state becomes Success<UserEntity?>, it calls viewModel.saveUser(state.data!) then navigates to AppRoutes.home.

**Why:** This is the correct injection point for FCM token registration after login. The FCM service call must be triggered here, after saveUser() confirms the JWT is persisted.

**How to apply:** Any post-login side effect (e.g., FCM device registration) should be triggered from _handleLoginNavigation() after saveUser() completes, before or after navigation. Alternatively, it can be called from LoginViewModel if the service is injected there.

SplashScreen also checks token presence: if user.token != null, navigates to home — meaning the app can resume a valid session without re-login. FCM token sync must also occur on this warm-start path (SplashScreen or app init).

SecureStorageService.getUser() is used to retrieve UserEntity. Token field is user.token (JWT). RefreshToken field is user.refreshToken.
