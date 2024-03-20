//
//  ViewController.m
//  AILinkBleSDKSourceCode
//
//  Created by iot_user on 2020/4/7.
//  Copyright © 2020 IOT. All rights reserved.
//

#import "ViewController.h"
#import "BroadcastScaleViewController.h"
#import "Runner-Swift.h"


@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    printf("asdasdadsadasdasd");
    BroadcastScaleViewController *vc = [[BroadcastScaleViewController alloc] init];
    vc.delegate = self;
//    vc.receiveData()
    // [self presentViewController:vc animated:YES completion:nil];
}
- (IBAction)click:(id)sender {
    printf("in clikcinngngngngnngasd");
    BroadcastScaleViewController *vc = [[BroadcastScaleViewController alloc] init];
    vc.delegate = self;
//    vc.receiveData()
    [self presentViewController:vc animated:YES completion:nil];
}

- (void)showData:(NSString*)data{
    printf("%s", [data UTF8String]);
}

- (void)passData:(NSString *)data {
    printf("\n%s\n", [data UTF8String]);
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
        if (appDelegate.dataHandler != nil) {
            appDelegate.dataHandler(data);
            printf("\nclosing viewController.m\n");
            // [self dismissViewControllerAnimated:YES completion:nil];
        }
}

- (void)receiveData:(int)gender secondInt:(int) age ThirdInt: (int) heightCm {
    NSLog(@"gender: %d\nage: %d\nheightCm: %d", gender,age,heightCm);
    // Process the received data
}

@end
