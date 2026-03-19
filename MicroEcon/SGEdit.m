//
//  SGEdit.m
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "SGEdit.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface SGEdit ()<GADBannerViewDelegate,GADInterstitialDelegate>

@property (strong, nonatomic) IBOutlet UITextView *answerTextView;
@property (strong, nonatomic) IBOutlet UITextView *questionTextView;
@property (weak, nonatomic) IBOutlet UIView *cellView;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;
@property(nonatomic, strong) DFPInterstitial *interstitial;

@end

@implementation SGEdit
@synthesize managedObjectContext = __managedObjectContext;
@synthesize topic = _topic;
@synthesize cellView, cellView2;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    [self.tableView setSeparatorColor:[UIColor clearColor]];
    
    self.answerTextView.text = self.topic.answer;
    self.questionTextView.text = self.topic.question;
    self.answerTextView.delegate = self;
    self.questionTextView.delegate = self;
    
    self.cellView.layer.cornerRadius = 2;
    self.cellView.layer.masksToBounds = NO;
    self.cellView.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView.layer.shadowOpacity = 0.2;
    self.cellView.layer.shadowRadius = 5;
    
    self.cellView2.layer.cornerRadius = 2;
    self.cellView2.layer.masksToBounds = NO;
    self.cellView2.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView2.layer.shadowOpacity = 0.2;
    self.cellView2.layer.shadowRadius = 5;
    if (@available(iOS 13.0, *)) {
        self.cellView.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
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

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {
    
    if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    return YES;
}

- (IBAction)save:(id)sender
{
    [self.topic setQuestion:self.questionTextView.text];
    [self.topic setAnswer:self.answerTextView.text];
    [self.managedObjectContext save:nil];
    [self.navigationController popViewControllerAnimated:YES];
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

@end

