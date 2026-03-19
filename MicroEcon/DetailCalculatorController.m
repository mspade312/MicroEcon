//
//  DetailCalculatorController.m
//  MicroEcon
//
//  Created by Michael Spade on 4/12/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "DetailCalculatorController.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface DetailCalculatorController ()<GADBannerViewDelegate,GADInterstitialDelegate>

@property (strong,nonatomic) IBOutlet UITableViewCell *cell1;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell2;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell3;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell4;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell5;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell6;

@property (strong, nonatomic) IBOutlet UILabel *textL1;
@property (strong, nonatomic) IBOutlet UILabel *textL2;
@property (strong, nonatomic) IBOutlet UILabel *textL3;
@property (strong, nonatomic) IBOutlet UILabel *textL4;
@property (strong, nonatomic) IBOutlet UILabel *textL5;
@property (strong, nonatomic) IBOutlet UILabel *textLTotal;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;
@property(nonatomic, strong) DFPInterstitial *interstitial;

@end

@implementation DetailCalculatorController

@synthesize text1,text2,text3,text4,text5,totalText;

- (void)viewDidLoad

{
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    self.cell1.layer.cornerRadius = 2;
    self.cell1.layer.masksToBounds = NO;
    self.cell1.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell1.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell1.layer.shadowOpacity = 0.2;
    self.cell1.layer.shadowRadius = 5;
    
    self.cell2.layer.cornerRadius = 2;
    self.cell2.layer.masksToBounds = NO;
    self.cell2.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell2.layer.shadowOpacity = 0.2;
    self.cell2.layer.shadowRadius = 5;
    
    self.cell3.layer.cornerRadius = 2;
    self.cell3.layer.masksToBounds = NO;
    self.cell3.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell3.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell3.layer.shadowOpacity = 0.2;
    self.cell3.layer.shadowRadius = 5;
    
    self.cell4.layer.cornerRadius = 2;
    self.cell4.layer.masksToBounds = NO;
    self.cell4.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell4.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell4.layer.shadowOpacity = 0.2;
    self.cell4.layer.shadowRadius = 5;
    
    self.cell5.layer.cornerRadius = 2;
    self.cell5.layer.masksToBounds = NO;
    self.cell5.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell5.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell5.layer.shadowOpacity = 0.2;
    self.cell5.layer.shadowRadius = 5;
    
    self.cell6.layer.cornerRadius = 2;
    self.cell6.layer.masksToBounds = NO;
    self.cell6.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell6.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell6.layer.shadowOpacity = 0.2;
    self.cell6.layer.shadowRadius = 5;
    
    if (@available(iOS 13.0, *)) {
        self.cell1.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell3.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell4.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell5.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell6.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
    {
        
        text1.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text2.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text3.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text4.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text5.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        totalText.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        
        text1.delegate = self;
        text2.delegate = self;
        text3.delegate = self;
        text4.delegate = self;
        text5.delegate = self;
        totalText.delegate = self;
    }
    self.navigationItem.title = self.formulaNameString;

    self.textL1.text = self.cell1String;
    self.textL2.text = self.cell2String;
    self.textL3.text = self.cell3String;
    self.textL4.text = self.cell4String;
    self.textL5.text = self.cell5String;
    self.textLTotal.text = self.totalCellString;
    
    if ([self.rowString hasPrefix:@"1"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"2"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"3"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"4"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"5"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"6"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"7"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"8"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"9"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"10"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"11"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"12"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/6895314144";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
    self.interstitial = [self createAndLoadInterstitial];
    }

    - (DFPInterstitial *)createAndLoadInterstitial {
            DFPInterstitial *interstitial = [[DFPInterstitial alloc] initWithAdUnitID:@"ca-app-pub-2206256185891076/5916212170"];
            interstitial.delegate = self;
            
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
            [interstitial loadRequest:[DFPRequest request]];
            return interstitial;
        }

        - (void)interstitialDidDismissScreen:(DFPInterstitial *)interstitial {
            self.interstitial = [self createAndLoadInterstitial];
            [self cancelButton];
    }

-(void)viewWillAppear:(BOOL)animated
{
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MicroEcon.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}


- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

-(void)viewDidAppear:(BOOL)animated
{
    [self calculate];
}

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField
{
	
	if (theTextField == theTextField)
    {
        [self calculate];
		[theTextField resignFirstResponder];
	}
    return NO;
	
}


- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

- (void)calculate
{
    
    if ([self.rowString hasPrefix:@"1"])
    {
        [self afcCalculate];
    }
    else if ([self.rowString hasPrefix:@"2"])
    {
        [self arCalculate];
    }
    else if ([self.rowString hasPrefix:@"3"])
    {
        [self atcCalculate];
    }
    else if ([self.rowString hasPrefix:@"4"])
    {
        [self avcCalculate];
    }
    else if ([self.rowString hasPrefix:@"5"])
    {
        [self cedCalculate];
    }
    else if ([self.rowString hasPrefix:@"6"])
    {
        [self iedCalculate];
    }
    else if ([self.rowString hasPrefix:@"7"])
    {
        [self mcCalculate];
    }
    else if ([self.rowString hasPrefix:@"8"])
    {
        [self mc2Calculate];
    }
    else if ([self.rowString hasPrefix:@"9"])
    {
        [self mrCalculate];
    }
    else if ([self.rowString hasPrefix:@"10"])
    {
        [self pedCalculate];
    }
    else if ([self.rowString hasPrefix:@"11"])
    {
        [self pesCalculate];
    }
    else if ([self.rowString hasPrefix:@"12"])
    {
        [self cyCalculate];
    }

}

- (void)afcCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)avcCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)atcCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)arCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)mcCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)mc2Calculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)mrCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
    
}


- (void)cyCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)pedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)iedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)cedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)pesCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}


-(IBAction)cancel:(id)sender
{
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *adLoadCount = [prefs stringForKey:@"adLoadCount"];
    int cancelCount = [adLoadCount intValue];
    cancelCount = cancelCount + 1;
    adLoadCount = [NSString stringWithFormat:@"%d",cancelCount];
    [prefs setObject:adLoadCount forKey:@"adLoadCount"];

    if ([adLoadCount hasSuffix:@"4"] || [adLoadCount hasSuffix:@"9"]){
        if (self.interstitial.isReady){
            if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MicroEcon.RemoveAds"]){
                [self cancelButton];
            }
            else{
                [self.interstitial presentFromRootViewController:self];
            }
        }
        else{
            [self cancelButton];
        }
    }
    else{
        [self cancelButton];
    }
}

-(void)cancelButton
{
    [self.navigationController popViewControllerAnimated:YES];
}



- (IBAction)addText:(id)sender
{
    [self calculate];
}


@end
