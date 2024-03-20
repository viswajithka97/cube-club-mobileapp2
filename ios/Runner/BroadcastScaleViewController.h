//
//  BroadcastScaleViewController.h
//  AILinkBleSDKSourceCode
//
//  Created by iot_user on 2020/9/12.
//  Copyright © 2020 IOT. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "DataDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface BroadcastScaleViewController : UIViewController
@property (nonatomic, weak) NSString<DataDelegate>* delegate;
- (void)receiveDataWithgender:(int)gender age:(int) age heightCm: (int) heightCm;
- (void)scanBle;
@end

NS_ASSUME_NONNULL_END
