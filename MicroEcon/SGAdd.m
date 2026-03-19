//
//  SGAdd.m
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "SGAdd.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface SGAdd ()<GADBannerViewDelegate>

@property (strong, nonatomic) IBOutlet UITextView *questionText;
@property (strong, nonatomic) IBOutlet UITextView *answerText;
@property (weak, nonatomic) IBOutlet UIView *cellView;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation SGAdd
@synthesize cellView, cellView2;
@synthesize managedObjectContext = __managedObjectContext;

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.hidesBackButton = YES;
    [self.tableView setSeparatorColor:[UIColor clearColor]];
    
    self.questionText.delegate = self;
    self.answerText.delegate = self;
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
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
    StudyGuide *topic = [NSEntityDescription insertNewObjectForEntityForName:@"StudyGuide"
                                                      inManagedObjectContext:self.managedObjectContext];
    topic.question = self.questionText.text;
    topic.answer = self.answerText.text;
    topic.type1 = self.guideTopicString;
    if ([self.guideTopicString hasSuffix:@"Test 1"])
    {
        topic.type2 = @"Midterm";
        topic.type3 = @"Final";
    }
    else if ([self.guideTopicString hasSuffix:@"Test 2"])
    {
        topic.type2 = @"Midterm";
        topic.type3 = @"Final";
    }
    else if ([self.guideTopicString hasSuffix:@"Midterm"])
    {
        topic.type2 = @"Midterm";
        topic.type3 = @"Final";
    }
    else if ([self.guideTopicString hasSuffix:@"Test 3"])
    {
        topic.type3 = @"Final";
    }
    else if ([self.guideTopicString hasSuffix:@"Test 4"])
    {
        topic.type3 = @"Final";
    }
    else if ([self.guideTopicString hasSuffix:@"Final"])
    {
        topic.type3 = @"Final";
    }
    else
    {
        
    }
    topic.course = @"English Composition";
    [self.managedObjectContext save:nil];
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}


@end
