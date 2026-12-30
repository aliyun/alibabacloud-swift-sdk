Pod::Spec.new do |spec|

  spec.name         = "AlibabacloudEmrServerlessSpark20230808"
  spec.version      = "2.6.0"
  spec.license      = "Apache 2.0"
  spec.summary      = "Alibaba Cloud emr-serverless-spark (20230808) SDK Library for Swift"
  spec.homepage     = "https://github.com/alibabacloud-sdk-swift/emr-serverless-spark-20230808" 
  spec.author       = { "Alibaba Cloud SDK" => "sdk-team@alibabacloud.com" }

  spec.source       = { :git => spec.homepage + '.git', :tag => spec.version }
  spec.source_files = 'Sources/**/*.swift'
  spec.resource_bundles = { 'AlibabacloudEmrServerlessSpark20230808_AlibabacloudEmrServerlessSpark20230808' => ['Sources/AlibabacloudEmrServerlessSpark20230808/sdk-version.txt'] }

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
