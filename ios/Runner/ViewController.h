//
//  ViewController.h
//  AILinkBleSDKSourceCode
//
//  Created by iot_user on 2020/4/7.
//  Copyright © 2020 IOT. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "DataDelegate.h"

@interface ViewController : UIViewController <DataDelegate>

- (void)receiveData:(int)gender secondInt:(int) age ThirdInt: (int) heightCm;
//@property (nonatomic, weak) id<DataDelegateForSwift> swiftDelegate;
//- (void)sendDataToSwift;

@end

