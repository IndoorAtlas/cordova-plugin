require 'json'

package = JSON.parse(File.read(File.join(__dir__, '/package.json')))

Pod::Spec.new do |s|
  s.name         = "RCTIndoorAtlas"
  s.version      = package['version']
  s.summary      = package['description']

  s.homepage     = package['homepage']
  s.authors      = package['author']
  s.license      = package['license']
  s.platform     = :ios, "12.0"

  s.source         = { :git => '' }
  s.source_files   = 'src/ios/**/*.{h,m}'
  s.preserve_paths = 'src/ios/**/*.{h,m}'

  s.ios.vendored_frameworks = 'src/ios/IndoorAtlas/IndoorAtlas.xcframework'

  s.dependency 'RCTCordova'
end
