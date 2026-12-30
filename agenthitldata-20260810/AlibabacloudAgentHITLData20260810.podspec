Pod::Spec.new do |spec|

  spec.name         = "AlibabacloudAgentHITLData20260810"
  spec.version      = "1.0.2"
  spec.license      = "Apache 2.0"
  spec.summary      = "Alibaba Cloud AgentHITLData (20260810) SDK Library for Swift"
  spec.homepage     = "https://github.com/alibabacloud-sdk-swift/agenthitldata-20260810" 
  spec.author       = { "Alibaba Cloud SDK" => "sdk-team@alibabacloud.com" }

  spec.source       = { :git => spec.homepage + '.git', :tag => spec.version }
  spec.source_files = 'Sources/**/*.swift'
  spec.resource_bundles = { 'AlibabacloudAgentHITLData20260810_AlibabacloudAgentHITLData20260810' => ['Sources/AlibabacloudAgentHITLData20260810/sdk-version.txt'] }

  spec.ios.framework   = 'Foundation'

  spec.ios.deployment_target     = '13.0'
  spec.osx.deployment_target     = '10.15'
  spec.watchos.deployment_target = '6.0'
  spec.tvos.deployment_target    = '13.0'

  spec.dependency 'Tea',  '>= 1.0.3', '< 2.0.0'
  spec.dependency 'TeaUtils',  '~> 1.1.1'
  spec.dependency 'AlibabacloudGatewayPOP',  '~> 0.0.5'
  spec.dependency 'AlibabacloudOpenApi',  '~> 1.2.0'
  spec.dependency 'AlibabaCloudOpenApiUtil',  '~> 1.0.2'
  spec.dependency 'AlibabacloudEndpointUtil',  '~> 1.0.0'

  spec.swift_version='5.6'
end
