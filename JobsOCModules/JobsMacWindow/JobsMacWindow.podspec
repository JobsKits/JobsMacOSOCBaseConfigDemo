Pod::Spec.new do |spec|
  spec.name             = 'JobsMacWindow'
  spec.version          = '1.0.0'
  spec.summary          = '管理原生窗口的居中、贴边、还原与置顶。'
  spec.homepage         = 'https://github.com/JobsKits/JobsMacOSOCBaseConfigDemo'
  spec.license          = { :type => 'Proprietary', :text => 'Copyright © 2026 Jobs. All rights reserved.' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform         = :osx, '13.0'
  spec.swift_version    = '5.0'
  spec.requires_arc     = true
  spec.source           = { :git => 'https://github.com/JobsKits/JobsMacOSOCBaseConfigDemo.git', :branch => 'main' }
  spec.static_framework = true

  spec.source_files = 'Sources/JobsMacWindow/**/*.{h,m}'
  spec.public_header_files = 'Sources/JobsMacWindow/include/*.h'
  spec.frameworks = ['AppKit']
  spec.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Sources/JobsMacWindow/include"',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }

  spec.test_spec 'Stability' do |tests|
    tests.source_files = 'Tests/JobsMacWindowTests/**/*.swift'
    tests.frameworks = ['XCTest', 'AppKit']
    tests.requires_app_host = false
  end
end
