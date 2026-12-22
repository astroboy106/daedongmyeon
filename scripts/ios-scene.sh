#!/bin/bash
# iOS 27부터 UIScene 방식이 필수 - 없으면 실행 즉시 종료됨
set -e
P=ios/App/App/Info.plist
B=/usr/libexec/PlistBuddy
K=:UIApplicationSceneManifest
$B -c "Delete $K" $P 2>/dev/null || true
$B -c "Add $K dict" $P
$B -c "Add $K:UIApplicationSupportsMultipleScenes bool false" $P
$B -c "Add $K:UISceneConfigurations dict" $P
$B -c "Add $K:UISceneConfigurations:UIWindowSceneSessionRoleApplication array" $P
R="$K:UISceneConfigurations:UIWindowSceneSessionRoleApplication:0"
$B -c "Add $R dict" $P
$B -c "Add $R:UISceneConfigurationName string Default Configuration" $P
$B -c "Add $R:UISceneDelegateClassName string SceneDelegate" $P
$B -c "Add $R:UISceneStoryboardFile string Main" $P
$B -c "Print $K" $P
# 앱 언어: 한국어 (스토어에 '한국어'로 표시)
$B -c "Set :CFBundleDevelopmentRegion ko" $P
$B -c "Delete :CFBundleLocalizations" $P 2>/dev/null || true
$B -c "Add :CFBundleLocalizations array" $P
$B -c "Add :CFBundleLocalizations:0 string ko" $P
X=ios/App/App.xcodeproj/project.pbxproj
sed -i '' 's/developmentRegion = en;/developmentRegion = ko;/' $X
grep -q "^[[:space:]]*ko,$" $X || sed -i '' 's/knownRegions = (/knownRegions = (\
				ko,/' $X
grep -n "developmentRegion\|knownRegions" -A3 $X | head -8
A=ios/App/App/AppDelegate.swift
grep -q "class SceneDelegate" $A || cat scripts/SceneDelegate.swift.txt >> $A
tail -n 16 $A
# 앱 아이콘: 홈 화면 아이콘과 동일 (1024 단일 크기)
I=ios/App/App/Assets.xcassets/AppIcon.appiconset
for f in $I/*.png; do cp resources/ios-icon-1024.png "$f"; done
ls -la $I
