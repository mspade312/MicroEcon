//
//  SGMain.m
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "SGMain.h"
#import "GuideCell.h"
#import "SGList.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface SGMain ()<GADBannerViewDelegate>
{
    NSArray *listArray;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation SGMain

- (void)viewDidLoad {
    [super viewDidLoad];
    
    listArray = [NSArray arrayWithObjects:
                 
                 NSLocalizedString(@"MicroEcon Test 1",@"MicroEcon Test 1"),
                 NSLocalizedString(@"MicroEcon Test 2",@"MicroEcon Test 2"),
                 NSLocalizedString(@"MicroEcon Midterm",@"MicroEcon Midterm"),
                 NSLocalizedString(@"MicroEcon Test 3",@"MicroEcon Test 3"),
                 NSLocalizedString(@"MicroEcon Test 4",@"MicroEcon Test 4"),
                 NSLocalizedString(@"MicroEcon Final",@"MicroEcon Final"),nil];
    
    self.tableView.rowHeight = 66.0;
    self.tableView.separatorColor = [UIColor clearColor];
    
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

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [listArray count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"guideCell";
    GuideCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[GuideCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    cell.nameLabel.text = [listArray objectAtIndex:indexPath.row];
    cell.sgCellView.layer.cornerRadius = 2;
    cell.sgCellView.layer.masksToBounds = NO;
    cell.sgCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.sgCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.sgCellView.layer.shadowOpacity = 0.2;
    cell.sgCellView.layer.shadowRadius = 5;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if (@available(iOS 13.0, *)) {
        cell.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        
    }
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"SGGuideSegue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        SGList *detailTemplateController = segue.destinationViewController;
        detailTemplateController.guideTestString = [listArray objectAtIndex:selectedRowIndex.row];
        detailTemplateController.managedObjectContext = self.managedObjectContext;
        
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

@end
