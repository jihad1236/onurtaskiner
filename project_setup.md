# Project setup

Install the rename tools once:

```bash
dart pub global activate rename
dart pub global activate change_app_package_name
```

```bash
# App name
rename setAppName --targets android,ios --value "Your App Name"

# Bundle IDs
rename setBundleId --targets android,ios --value com.yourcompany.appname

# Android package name
dart pub global run change_app_package_name:main com.yourcompany.appname

# Launcher icons
dart run flutter_launcher_icons

flutter clean && flutter pub get
```
