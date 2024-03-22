//
//  BroadcastScaleViewController.m
//  AILinkBleSDKSourceCode
//
//  Created by iot_user on 2020/9/12.
//  Copyright © 2020 IOT. All rights reserved.
//

#import "BroadcastScaleViewController.h"
#import "ViewController.h"
#import <AILinkBleSDK/ELBroadcastScaleBleManager.h>
#import <AILinkBleSDK/AlgorithmSDK.h>
#import <AILinkBleSDK/BfsCalculateSDK.h>
#import "Masonry.h"
#import "DataDelegate.h"
#import "Runner-Swift.h"



@interface BroadcastScaleViewController ()<BroadcastScaleBleDelegate>
@property (nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UILabel *statusLbl;
@property (nonatomic, strong) UIButton *myButton;
@property (nonatomic, strong) NSString *dataToSend;
@property int gender;
@property int age;
@property int heightCm;
@property double weight;
@property NSString *unit;



@end

@implementation BroadcastScaleViewController


- (void)buttonTapped:(UIButton *)sender {
    NSLog(@"weight: %.1f\n",self.weight);
    AlgorithmModel *alg = [AlgorithmSDK getBodyfatWithWeight:self.weight adc:501 sex:(self.gender) age:self.age height:self.heightCm algNum:1];
    BfsCalculateItem *item = [BfsCalculateSDK getBodyfatItemWithSex:(BfsUserSex_Male) height:self.heightCm weight:self.weight bfr:alg.bfr rom:alg.rom pp:alg.pp];
    
    NSDictionary *dataDictionary = @{
        @"weight": @(self.weight),
        @"weightUnit": self.unit,
        @"bfr": alg.bfr,
        @"bmi": alg.bmi,
        @"bm": alg.bm,
        @"sfr": alg.sfr,
        @"uvi": alg.uvi,
        @"rom": alg.rom,
        @"bmr": alg.bmr,
        @"vwc": alg.vwc,
        @"physicalAge": alg.physicalAge,
        @"pp": alg.pp
    };

    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dataDictionary options:NSJSONWritingPrettyPrinted error:&error];
    
    if (!jsonData) {
        NSLog(@"Error creating JSON data: %@", error.localizedDescription);
        return;
    }
    
    NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    self.dataToSend = jsonString;
    
    NSLog(@"JSON String: %@", jsonString);
    
    // Delay the execution
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
        if (appDelegate.dataHandler != nil) {
            appDelegate.dataHandler(self.dataToSend);
            NSLog(@"application: data: %@", self.dataToSend);
            printf("\n application: closing viewController.m\n");
        }
    });
    
        [[ELBroadcastScaleBleManager shareManager] stopScan];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    // Start scanning and set delegate as usual
    [ELBroadcastScaleBleManager shareManager].broadcastScaleBleDelegate = self;
    [[ELBroadcastScaleBleManager shareManager] startScan];
}
- (void)scanBle {
    // [super viewDidLoad];
    // Start scanning and set delegate as usual
    [ELBroadcastScaleBleManager shareManager].broadcastScaleBleDelegate = self;
    [[ELBroadcastScaleBleManager shareManager] startScan];
}


-(void)broadcastScaleBleDataModel:(ELBroadcastScaleDataModel *)model{
    switch (model.testStatus) {
        case BroadcastScaleTestStatusWeightTesting:
        {
            self.statusLbl.text = @"Weight testing";
        }
            break;
        case BroadcastScaleTestStatusADCTesting: {
            self.statusLbl.text = @"Impedance testing";
            break;
        }
        case BroadcastScaleTestStatusADCTestSuccess: {
            self.statusLbl.text = @"Impedance test success";
            break;
        }
        case BroadcastScaleTestStatusADCTestFailed: {
            self.statusLbl.text = @"Impedance test failed";
            break;
        }
        case BroadcastScaleTestStatusTestEnd: {
            self.statusLbl.text = @"Test end";
            
            break;
        }
           
    }
    
    
    NSString *testData = [NSString stringWithFormat:@"{\"weight\":%@,\"unit\":%@}",model.weight,AiLinkBleWeightUnitDic[@(model.weightUnit)]];
    self.dataToSend = testData;
    self.weight = [model.weight doubleValue];
    self.unit = AiLinkBleWeightUnitDic[@(model.weightUnit)];
    [self addLog:testData];
    [self buttonTapped:nil];
}

-(void)broadcastScaleBleUpdateState:(ELBluetoothState)state{
    if (state == ELBluetoothStateAvailable) {
        self.statusLbl.text = @"Connecting";
    }else if (state == ELBluetoothStateUnavailable){
        self.statusLbl.text = @"Bluetooth is disconnected";
    }

}

-(void)addLog:(NSString *)log{
    self.textView.text = [NSString stringWithFormat:@"%@\n",log];
}

// -(void)setupUI{
    
//     self.statusLbl = [[UILabel alloc] init];
//     self.statusLbl.text = @"Connecting";
//     self.statusLbl.adjustsFontSizeToFitWidth = YES;
//     self.statusLbl.font = [UIFont boldSystemFontOfSize:20];
//     self.statusLbl.textColor = [UIColor redColor];
//     self.statusLbl.textAlignment = NSTextAlignmentCenter;
//     [self.view addSubview:self.statusLbl];
//     [self.statusLbl mas_makeConstraints:^(MASConstraintMaker *make) {
//         make.top.offset(90);
//         make.height.mas_equalTo(40);
//         make.left.mas_equalTo(10);
//         make.right.mas_equalTo(-10);
//     }];
    
//     self.textView = [[UITextView alloc] init];
//     self.textView.backgroundColor = [UIColor lightGrayColor];
//     self.textView.text = @"Log";
//     self.textView.textColor = [UIColor redColor];
//     [self.view addSubview:self.textView];
//     [self.textView mas_makeConstraints:^(MASConstraintMaker *make) {
//         make.top.equalTo(self.statusLbl.mas_bottom).offset(20);
//         make.centerX.offset(0);
//         make.width.equalTo(self.statusLbl);
//         make.bottom.offset(-34);
//     }];
    
    
// }

-(void)dealloc{
    
    [[ELBroadcastScaleBleManager shareManager] stopScan];
}


- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.textView.text = @"kajsbdabd";
    self.textView.textColor=UIColor.blueColor;
    

#warning --- test algorithm
    
    

//    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Test Algorithm" message:str preferredStyle:(UIAlertControllerStyleAlert)];
//    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:(UIAlertActionStyleDefault) handler:nil]];
//    [self presentViewController:alert animated:YES completion:nil];

}

- (void)receiveDataWithgender:(int)gender age:(int) age heightCm: (int) heightCm {
    NSLog(@"gender: %d\nage: %d\nheightCm: %d", gender,age,heightCm);
    self.gender = gender;
    self.age = age;
    self.heightCm = heightCm;
    

    // Process the received data
}


@end
