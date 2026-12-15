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
A=ios/App/App/AppDelegate.swift
grep -q "class SceneDelegate" $A || cat scripts/SceneDelegate.swift.txt >> $A
tail -n 16 $A
