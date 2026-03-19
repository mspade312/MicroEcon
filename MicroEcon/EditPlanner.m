//
//  EditPlanner.m
//  MicroEcon
//
//  Created by Michael Spade on 11/28/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "EditPlanner.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface EditPlanner ()<GADBannerViewDelegate,GADInterstitialDelegate>

@property (nonatomic, retain) IBOutlet UITextView *sunday;
@property (nonatomic, retain) IBOutlet UITextView *monday;
@property (nonatomic, retain) IBOutlet UITextView *tuesday;
@property (nonatomic, retain) IBOutlet UITextView *wednesday;
@property (nonatomic, retain) IBOutlet UITextView *thursday;
@property (nonatomic, retain) IBOutlet UITextView *friday;
@property (nonatomic, retain) IBOutlet UITextView *saturday;
@property (nonatomic, retain) IBOutlet UINavigationItem *navBarTitle;
@property (nonatomic, retain) IBOutlet UILabel *dayTitle;
@property (weak, nonatomic) IBOutlet UIView *cellView;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;
@property(nonatomic, strong) DFPInterstitial *interstitial;

@end

@implementation EditPlanner

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tabBarController.tabBar.hidden = YES;

    self.cellView.layer.cornerRadius = 2;
    self.cellView.layer.masksToBounds = NO;
    self.cellView.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView.layer.shadowOpacity = 0.2;
    self.cellView.layer.shadowRadius = 5;
    if (@available(iOS 13.0, *)) {
        self.cellView.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    self.sunday.hidden = NO;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    
    self.sunday.delegate = self;
    self.monday.delegate = self;
    self.tuesday.delegate = self;
    self.wednesday.delegate = self;
    self.thursday.delegate = self;
    self.friday.delegate = self;
    self.saturday.delegate = self;
    
    self.dayTitle.text = @"Sunday";
    self.navBarTitle.title = self.plannerWeekString;
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    
    if ([self.plannerWeekString hasSuffix:@"Week 1"])
    {
        self.sunday.text = [prefs stringForKey:@"week1Day1"];
        self.monday.text = [prefs stringForKey:@"week1Day2"];
        self.tuesday.text = [prefs stringForKey:@"week1Day3"];
        self.wednesday.text = [prefs stringForKey:@"week1Day4"];
        self.thursday.text = [prefs stringForKey:@"week1Day5"];
        self.friday.text = [prefs stringForKey:@"week1Day6"];
        self.saturday.text = [prefs stringForKey:@"week1Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 2"])
    {
        self.sunday.text = [prefs stringForKey:@"week2Day1"];
        self.monday.text = [prefs stringForKey:@"week2Day2"];
        self.tuesday.text = [prefs stringForKey:@"week2Day3"];
        self.wednesday.text = [prefs stringForKey:@"week2Day4"];
        self.thursday.text = [prefs stringForKey:@"week2Day5"];
        self.friday.text = [prefs stringForKey:@"week2Day6"];
        self.saturday.text = [prefs stringForKey:@"week2Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 3"])
    {
        self.sunday.text = [prefs stringForKey:@"week3Day1"];
        self.monday.text = [prefs stringForKey:@"week3Day2"];
        self.tuesday.text = [prefs stringForKey:@"week3Day3"];
        self.wednesday.text = [prefs stringForKey:@"week3Day4"];
        self.thursday.text = [prefs stringForKey:@"week3Day5"];
        self.friday.text = [prefs stringForKey:@"week3Day6"];
        self.saturday.text = [prefs stringForKey:@"week3Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 4"])
    {
        self.sunday.text = [prefs stringForKey:@"week4Day1"];
        self.monday.text = [prefs stringForKey:@"week4Day2"];
        self.tuesday.text = [prefs stringForKey:@"week4Day3"];
        self.wednesday.text = [prefs stringForKey:@"week4Day4"];
        self.thursday.text = [prefs stringForKey:@"week4Day5"];
        self.friday.text = [prefs stringForKey:@"week4Day6"];
        self.saturday.text = [prefs stringForKey:@"week4Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 5"])
    {
        self.sunday.text = [prefs stringForKey:@"week5Day1"];
        self.monday.text = [prefs stringForKey:@"week5Day2"];
        self.tuesday.text = [prefs stringForKey:@"week5Day3"];
        self.wednesday.text = [prefs stringForKey:@"week5Day4"];
        self.thursday.text = [prefs stringForKey:@"week5Day5"];
        self.friday.text = [prefs stringForKey:@"week5Day6"];
        self.saturday.text = [prefs stringForKey:@"week5Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 6"])
    {
        self.sunday.text = [prefs stringForKey:@"week6Day1"];
        self.monday.text = [prefs stringForKey:@"week6Day2"];
        self.tuesday.text = [prefs stringForKey:@"week6Day3"];
        self.wednesday.text = [prefs stringForKey:@"week6Day4"];
        self.thursday.text = [prefs stringForKey:@"week6Day5"];
        self.friday.text = [prefs stringForKey:@"week6Day6"];
        self.saturday.text = [prefs stringForKey:@"week6Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 7"])
    {
        self.sunday.text = [prefs stringForKey:@"week7Day1"];
        self.monday.text = [prefs stringForKey:@"week7Day2"];
        self.tuesday.text = [prefs stringForKey:@"week7Day3"];
        self.wednesday.text = [prefs stringForKey:@"week7Day4"];
        self.thursday.text = [prefs stringForKey:@"week7Day5"];
        self.friday.text = [prefs stringForKey:@"week7Day6"];
        self.saturday.text = [prefs stringForKey:@"week7Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 8"])
    {
        self.sunday.text = [prefs stringForKey:@"week8Day1"];
        self.monday.text = [prefs stringForKey:@"week8Day2"];
        self.tuesday.text = [prefs stringForKey:@"week8Day3"];
        self.wednesday.text = [prefs stringForKey:@"week8Day4"];
        self.thursday.text = [prefs stringForKey:@"week8Day5"];
        self.friday.text = [prefs stringForKey:@"week8Day6"];
        self.saturday.text = [prefs stringForKey:@"week8Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 9"])
    {
        self.sunday.text = [prefs stringForKey:@"week9Day1"];
        self.monday.text = [prefs stringForKey:@"week9Day2"];
        self.tuesday.text = [prefs stringForKey:@"week9Day3"];
        self.wednesday.text = [prefs stringForKey:@"week9Day4"];
        self.thursday.text = [prefs stringForKey:@"week9Day5"];
        self.friday.text = [prefs stringForKey:@"week9Day6"];
        self.saturday.text = [prefs stringForKey:@"week9Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 10"])
    {
        self.sunday.text = [prefs stringForKey:@"week10Day1"];
        self.monday.text = [prefs stringForKey:@"week10Day2"];
        self.tuesday.text = [prefs stringForKey:@"week10Day3"];
        self.wednesday.text = [prefs stringForKey:@"week10Day4"];
        self.thursday.text = [prefs stringForKey:@"week10Day5"];
        self.friday.text = [prefs stringForKey:@"week10Day6"];
        self.saturday.text = [prefs stringForKey:@"week10Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 11"])
    {
        self.sunday.text = [prefs stringForKey:@"week11Day1"];
        self.monday.text = [prefs stringForKey:@"week11Day2"];
        self.tuesday.text = [prefs stringForKey:@"week11Day3"];
        self.wednesday.text = [prefs stringForKey:@"week11Day4"];
        self.thursday.text = [prefs stringForKey:@"week11Day5"];
        self.friday.text = [prefs stringForKey:@"week11Day6"];
        self.saturday.text = [prefs stringForKey:@"week11Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 12"])
    {
        self.sunday.text = [prefs stringForKey:@"week12Day1"];
        self.monday.text = [prefs stringForKey:@"week12Day2"];
        self.tuesday.text = [prefs stringForKey:@"week12Day3"];
        self.wednesday.text = [prefs stringForKey:@"week12Day4"];
        self.thursday.text = [prefs stringForKey:@"week12Day5"];
        self.friday.text = [prefs stringForKey:@"week12Day6"];
        self.saturday.text = [prefs stringForKey:@"week12Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 13"])
    {
        self.sunday.text = [prefs stringForKey:@"week13Day1"];
        self.monday.text = [prefs stringForKey:@"week13Day2"];
        self.tuesday.text = [prefs stringForKey:@"week13Day3"];
        self.wednesday.text = [prefs stringForKey:@"week13Day4"];
        self.thursday.text = [prefs stringForKey:@"week13Day5"];
        self.friday.text = [prefs stringForKey:@"week13Day6"];
        self.saturday.text = [prefs stringForKey:@"week13Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 14"])
    {
        self.sunday.text = [prefs stringForKey:@"week14Day1"];
        self.monday.text = [prefs stringForKey:@"week14Day2"];
        self.tuesday.text = [prefs stringForKey:@"week14Day3"];
        self.wednesday.text = [prefs stringForKey:@"week14Day4"];
        self.thursday.text = [prefs stringForKey:@"week14Day5"];
        self.friday.text = [prefs stringForKey:@"week14Day6"];
        self.saturday.text = [prefs stringForKey:@"week14Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 15"])
    {
        self.sunday.text = [prefs stringForKey:@"week15Day1"];
        self.monday.text = [prefs stringForKey:@"week15Day2"];
        self.tuesday.text = [prefs stringForKey:@"week15Day3"];
        self.wednesday.text = [prefs stringForKey:@"week15Day4"];
        self.thursday.text = [prefs stringForKey:@"week15Day5"];
        self.friday.text = [prefs stringForKey:@"week15Day6"];
        self.saturday.text = [prefs stringForKey:@"week15Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 16"])
    {
        self.sunday.text = [prefs stringForKey:@"week16Day1"];
        self.monday.text = [prefs stringForKey:@"week16Day2"];
        self.tuesday.text = [prefs stringForKey:@"week16Day3"];
        self.wednesday.text = [prefs stringForKey:@"week16Day4"];
        self.thursday.text = [prefs stringForKey:@"week16Day5"];
        self.friday.text = [prefs stringForKey:@"week16Day6"];
        self.saturday.text = [prefs stringForKey:@"week16Day7"];
    }
    else
    {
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

-(IBAction)save:(id)sender
{
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *day1 = self.sunday.text;
    NSString *day2 = self.monday.text;
    NSString *day3 = self.tuesday.text;
    NSString *day4 = self.wednesday.text;
    NSString *day5 = self.thursday.text;
    NSString *day6 = self.friday.text;
    NSString *day7 = self.saturday.text;
    
    if ([self.plannerWeekString hasSuffix:@"Week 1"])
    {
        [prefs setObject:day1 forKey:@"week1Day1"];
        [prefs setObject:day2 forKey:@"week1Day2"];
        [prefs setObject:day3 forKey:@"week1Day3"];
        [prefs setObject:day4 forKey:@"week1Day4"];
        [prefs setObject:day5 forKey:@"week1Day5"];
        [prefs setObject:day6 forKey:@"week1Day6"];
        [prefs setObject:day7 forKey:@"week1Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 2"])
    {
        [prefs setObject:day1 forKey:@"week2Day1"];
        [prefs setObject:day2 forKey:@"week2Day2"];
        [prefs setObject:day3 forKey:@"week2Day3"];
        [prefs setObject:day4 forKey:@"week2Day4"];
        [prefs setObject:day5 forKey:@"week2Day5"];
        [prefs setObject:day6 forKey:@"week2Day6"];
        [prefs setObject:day7 forKey:@"week2Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 3"])
    {
        [prefs setObject:day1 forKey:@"week3Day1"];
        [prefs setObject:day2 forKey:@"week3Day2"];
        [prefs setObject:day3 forKey:@"week3Day3"];
        [prefs setObject:day4 forKey:@"week3Day4"];
        [prefs setObject:day5 forKey:@"week3Day5"];
        [prefs setObject:day6 forKey:@"week3Day6"];
        [prefs setObject:day7 forKey:@"week3Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 4"])
    {
        [prefs setObject:day1 forKey:@"week4Day1"];
        [prefs setObject:day2 forKey:@"week4Day2"];
        [prefs setObject:day3 forKey:@"week4Day3"];
        [prefs setObject:day4 forKey:@"week4Day4"];
        [prefs setObject:day5 forKey:@"week4Day5"];
        [prefs setObject:day6 forKey:@"week4Day6"];
        [prefs setObject:day7 forKey:@"week4Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 5"])
    {
        [prefs setObject:day1 forKey:@"week5Day1"];
        [prefs setObject:day2 forKey:@"week5Day2"];
        [prefs setObject:day3 forKey:@"week5Day3"];
        [prefs setObject:day4 forKey:@"week5Day4"];
        [prefs setObject:day5 forKey:@"week5Day5"];
        [prefs setObject:day6 forKey:@"week5Day6"];
        [prefs setObject:day7 forKey:@"week5Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 6"])
    {
        [prefs setObject:day1 forKey:@"week6Day1"];
        [prefs setObject:day2 forKey:@"week6Day2"];
        [prefs setObject:day3 forKey:@"week6Day3"];
        [prefs setObject:day4 forKey:@"week6Day4"];
        [prefs setObject:day5 forKey:@"week6Day5"];
        [prefs setObject:day6 forKey:@"week6Day6"];
        [prefs setObject:day7 forKey:@"week6Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 7"])
    {
        [prefs setObject:day1 forKey:@"week7Day1"];
        [prefs setObject:day2 forKey:@"week7Day2"];
        [prefs setObject:day3 forKey:@"week7Day3"];
        [prefs setObject:day4 forKey:@"week7Day4"];
        [prefs setObject:day5 forKey:@"week7Day5"];
        [prefs setObject:day6 forKey:@"week7Day6"];
        [prefs setObject:day7 forKey:@"week7Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 8"])
    {
        [prefs setObject:day1 forKey:@"week8Day1"];
        [prefs setObject:day2 forKey:@"week8Day2"];
        [prefs setObject:day3 forKey:@"week8Day3"];
        [prefs setObject:day4 forKey:@"week8Day4"];
        [prefs setObject:day5 forKey:@"week8Day5"];
        [prefs setObject:day6 forKey:@"week8Day6"];
        [prefs setObject:day7 forKey:@"week8Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 9"])
    {
        [prefs setObject:day1 forKey:@"week9Day1"];
        [prefs setObject:day2 forKey:@"week9Day2"];
        [prefs setObject:day3 forKey:@"week9Day3"];
        [prefs setObject:day4 forKey:@"week9Day4"];
        [prefs setObject:day5 forKey:@"week9Day5"];
        [prefs setObject:day6 forKey:@"week9Day6"];
        [prefs setObject:day7 forKey:@"week9Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 10"])
    {
        [prefs setObject:day1 forKey:@"week10Day1"];
        [prefs setObject:day2 forKey:@"week10Day2"];
        [prefs setObject:day3 forKey:@"week10Day3"];
        [prefs setObject:day4 forKey:@"week10Day4"];
        [prefs setObject:day5 forKey:@"week10Day5"];
        [prefs setObject:day6 forKey:@"week10Day6"];
        [prefs setObject:day7 forKey:@"week10Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 11"])
    {
        [prefs setObject:day1 forKey:@"week11Day1"];
        [prefs setObject:day2 forKey:@"week11Day2"];
        [prefs setObject:day3 forKey:@"week11Day3"];
        [prefs setObject:day4 forKey:@"week11Day4"];
        [prefs setObject:day5 forKey:@"week11Day5"];
        [prefs setObject:day6 forKey:@"week11Day6"];
        [prefs setObject:day7 forKey:@"week11Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 12"])
    {
        [prefs setObject:day1 forKey:@"week12Day1"];
        [prefs setObject:day2 forKey:@"week12Day2"];
        [prefs setObject:day3 forKey:@"week12Day3"];
        [prefs setObject:day4 forKey:@"week12Day4"];
        [prefs setObject:day5 forKey:@"week12Day5"];
        [prefs setObject:day6 forKey:@"week12Day6"];
        [prefs setObject:day7 forKey:@"week12Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 13"])
    {
        [prefs setObject:day1 forKey:@"week13Day1"];
        [prefs setObject:day2 forKey:@"week13Day2"];
        [prefs setObject:day3 forKey:@"week13Day3"];
        [prefs setObject:day4 forKey:@"week13Day4"];
        [prefs setObject:day5 forKey:@"week13Day5"];
        [prefs setObject:day6 forKey:@"week13Day6"];
        [prefs setObject:day7 forKey:@"week13Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 14"])
    {
        [prefs setObject:day1 forKey:@"week14Day1"];
        [prefs setObject:day2 forKey:@"week14Day2"];
        [prefs setObject:day3 forKey:@"week14Day3"];
        [prefs setObject:day4 forKey:@"week14Day4"];
        [prefs setObject:day5 forKey:@"week14Day5"];
        [prefs setObject:day6 forKey:@"week14Day6"];
        [prefs setObject:day7 forKey:@"week14Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 15"])
    {
        [prefs setObject:day1 forKey:@"week15Day1"];
        [prefs setObject:day2 forKey:@"week15Day2"];
        [prefs setObject:day3 forKey:@"week15Day3"];
        [prefs setObject:day4 forKey:@"week15Day4"];
        [prefs setObject:day5 forKey:@"week15Day5"];
        [prefs setObject:day6 forKey:@"week15Day6"];
        [prefs setObject:day7 forKey:@"week15Day7"];
    }
    else if ([self.plannerWeekString hasSuffix:@"Week 16"])
    {
        [prefs setObject:day1 forKey:@"week16Day1"];
        [prefs setObject:day2 forKey:@"week16Day2"];
        [prefs setObject:day3 forKey:@"week16Day3"];
        [prefs setObject:day4 forKey:@"week16Day4"];
        [prefs setObject:day5 forKey:@"week16Day5"];
        [prefs setObject:day6 forKey:@"week16Day6"];
        [prefs setObject:day7 forKey:@"week16Day7"];
    }
    else
    {
    }
    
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

-(IBAction)sunday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = NO;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Sunday";
}

-(IBAction)monday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = NO;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Monday";
}

-(IBAction)tuesday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = YES;
    self.tuesday.hidden = NO;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Tuesday";
}

-(IBAction)wednesday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = NO;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Wednesday";
}

-(IBAction)thursday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = NO;
    self.friday.hidden = YES;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Thursday";
}

-(IBAction)friday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = NO;
    self.saturday.hidden = YES;
    self.dayTitle.text = @"Friday";
}

-(IBAction)saturday:(id)sender
{
    [UIView beginAnimations:@"Flip" context:nil];
    [UIView setAnimationDuration:1.0];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionCurlUp forView:self.cellView cache:YES];
    [UIView commitAnimations];
    self.sunday.hidden = YES;
    self.monday.hidden = YES;
    self.tuesday.hidden = YES;
    self.wednesday.hidden = YES;
    self.thursday.hidden = YES;
    self.friday.hidden = YES;
    self.saturday.hidden = NO;
    self.dayTitle.text = @"Saturday";
}

@end
