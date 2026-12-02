Pod::Spec.new do |spec|
  spec.name         = "LevelPlayMediationBidscubeAdapter"
  spec.version      = "1.1.0"
  spec.summary      = "Bidscube LevelPlay custom adapter for iOS"
  spec.description  = <<-DESC
                      LevelPlay custom network adapter for Bidscube on iOS.
                      Depends on bidscubeSdk 1.2.13 and IronSourceSDK 9.3.0.0. iOS 14.0+.
                      Apple TV is not a LevelPlay target: IronSourceSDK publishes an iOS slice only.
                      DESC

  spec.homepage     = "https://github.com/BidsCube/LevelPlay-SDK-for-BidsCube-iOS"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author       = { "Bidscube" => "dev@bidscube.com" }

  spec.platform     = :ios, "14.0"
  spec.ios.deployment_target = "14.0"
  spec.swift_versions = ["5.9"]

  spec.source       = { :git => "https://github.com/BidsCube/LevelPlay-SDK-for-BidsCube-iOS.git", :tag => "v#{spec.version}" }

  spec.source_files = "Sources/LevelPlayMediationBidscubeAdapter/**/*.swift"
  spec.resource_bundles = {
    "LevelPlayMediationBidscubeAdapter_Privacy" => "Sources/LevelPlayMediationBidscubeAdapter/PrivacyInfo.xcprivacy"
  }

  spec.dependency "bidscubeSdk", "1.2.13"
  spec.dependency "IronSourceSDK", "9.3.0.0"
end
