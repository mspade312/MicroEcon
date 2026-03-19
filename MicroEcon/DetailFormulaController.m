//
//  DetailFormulaController.m
//  MicroEcon
//
//  Created by Michael Spade on 4/12/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "DetailFormulaController.h"
#import "CustomBackground.h"
#import <StoreKit/StoreKit.h>
#import <GoogleMobileAds/GoogleMobileAds.h>


@interface DetailFormulaController ()<GADBannerViewDelegate,GADInterstitialDelegate>

@property (strong,nonatomic) IBOutlet UILabel *formulaText;
@property (strong,nonatomic) IBOutlet UITextView *formulaDescriptionText;
@property (strong,nonatomic) IBOutlet UINavigationItem *formulaNameText;

@property (strong,nonatomic) IBOutlet UIView *cell1;
@property (strong,nonatomic) IBOutlet UIView *cell2;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;
@property(nonatomic, strong) DFPInterstitial *interstitial;

@end

@implementation DetailFormulaController



- (void)viewDidLoad
{
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    [super viewDidLoad];
    
    self.navigationItem.title = self.formulaNameString;
    self.formulaText.text = self.formulaString;
    self.formulaDescriptionText.text = self.formulaDescriptionString;
    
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
    
    if (@available(iOS 13.0, *)) {
        self.cell1.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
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



- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

/*- (IBAction)nextButton:(id)sender
{
    [self.delegate next:self];
    
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.view cache:YES];
    [UIView commitAnimations];
}

- (IBAction)previousButton:(id)sender
{
    [self.delegate previous:self];
    
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlDown forView:self.view cache:YES];
    [UIView commitAnimations];
}*/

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
