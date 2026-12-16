Pod::Spec.new do |s|
  s.name             = 'sber_id_sdk'
  s.version          = '0.2.6'
  s.summary          = 'Sber ID authentication plugin for Flutter.'
  s.description      = <<-DESC
Flutter plugin for Sber ID authentication on iOS and Android.
iOS: SIDSDK 4.1.2 from GitVerse (SPM product SIDSDKDynamic). Android: SIDSDK_CORE 1.10.0 and SIDSDK_ELK 1.10.0.
                       DESC
  s.homepage         = 'https://github.com/Mihalcov/sber_id'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Nurulloh' => 'nabduvahed@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'sber_id_sdk/Sources/sber_id_sdk/**/*.swift'
  s.resource_bundles = { 'sber_id_privacy' => ['sber_id_sdk/Sources/sber_id_sdk/PrivacyInfo.xcprivacy'] }
  s.dependency 'Flutter'
  # SIDSDK 4.1.x is published on GitVerse, not yet on CocoaPods trunk (last trunk: 4.0.2).
  # Download the official dynamic xcframework during pod install.
  s.dependency 'ClickstreamSDK', '~> 1.7.0'
  s.prepare_command = <<-CMD
    set -euo pipefail
    mkdir -p Frameworks
    curl -fsSL -o /tmp/SIDSDKDynamic-4.1.2.zip \
      "https://gitverse.ru/api/packages/sid_neon/generic/sidsdk_dynamic/4.1.2/SIDSDKDynamic.zip"
    rm -rf Frameworks/SIDSDK.xcframework
    unzip -qo /tmp/SIDSDKDynamic-4.1.2.zip -d Frameworks
  CMD
  s.vendored_frameworks = 'Frameworks/SIDSDK.xcframework'
  s.preserve_paths = 'Frameworks/**'
  s.platform = :ios, '15.0'
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'BUILD_LIBRARY_FOR_DISTRIBUTION' => 'YES',
    'OTHER_LDFLAGS' => '$(inherited) -framework SIDSDK'
  }
  s.user_target_xcconfig = {
    'OTHER_LDFLAGS' => '$(inherited) -framework SIDSDK'
  }
end
