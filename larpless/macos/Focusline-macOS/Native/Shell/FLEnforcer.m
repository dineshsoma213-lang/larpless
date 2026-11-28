#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_MODULE(FLEnforcer, NSObject)
RCT_EXTERN_METHOD(closeDistractingApp:(NSString *)appName resolve:(RCTPromiseResolveBlock)resolve reject:(RCTPromiseRejectBlock)reject)
@end
