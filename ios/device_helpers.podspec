#
# CocoaPods podspec; Swift sources live under ios/device_helpers/Sources for SPM parity.
#
Pod::Spec.new do |s|
  s.name             = 'device_helpers'
  s.version          = '2.1.2'
  s.summary          = 'Flutter device information and utilities'
  s.description      = <<-DESC
  Cross-platform device helpers for Flutter apps.
                       DESC
  s.homepage         = 'http://gece.dev'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'gece.dev' => 'omr.gven@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'device_helpers/Sources/device_helpers/**/*.swift'
  s.resource_bundles = { 'device_helpers_privacy' => ['device_helpers/Sources/device_helpers/PrivacyInfo.xcprivacy'] }
  s.dependency       'Flutter'
  s.platform         = :ios, '13.0'
  s.swift_version    = '5.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
  }
end
