//
//  PlannerMain.m
//  MicroEcon
//
//  Created by Michael Spade on 11/28/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "PlannerMain.h"
#import "PlannerCell.h"
#import "EditPlanner.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface PlannerMain ()<GADBannerViewDelegate>
{
    NSArray *listArray;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation PlannerMain

- (void)viewDidLoad {
    [super viewDidLoad];
    
    listArray = [NSArray arrayWithObjects:
                 NSLocalizedString(@"Planner Week 1",@"Planner Week 1"),
                 NSLocalizedString(@"Planner Week 2",@"Planner Week 2"),
                 NSLocalizedString(@"Planner Week 3",@"Planner Week 3"),
                 NSLocalizedString(@"Planner Week 4",@"Planner Week 4"),
                 NSLocalizedString(@"Planner Week 5",@"Planner Week 5"),
                 NSLocalizedString(@"Planner Week 6",@"Planner Week 6"),
                 NSLocalizedString(@"Planner Week 7",@"Planner Week 7"),
                 NSLocalizedString(@"Planner Week 8",@"Planner Week 8"),
                 NSLocalizedString(@"Planner Week 9",@"Planner Week 9"),
                 NSLocalizedString(@"Planner Week 10",@"Planner Week 10"),
                 NSLocalizedString(@"Planner Week 11",@"Planner Week 11"),
                 NSLocalizedString(@"Planner Week 12",@"Planner Week 12"),
                 NSLocalizedString(@"Planner Week 13",@"Planner Week 13"),
                 NSLocalizedString(@"Planner Week 14",@"Planner Week 14"),
                 NSLocalizedString(@"Planner Week 15",@"Planner Week 15"),
                 NSLocalizedString(@"Planner Week 16",@"Planner Week 16"),
                 nil];
    
    
    self.tableView.separatorColor = [UIColor clearColor];
    self.tableView.rowHeight = 66.0;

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
    self.tabBarController.tabBar.hidden = NO;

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
    static NSString *simpleTableIdentifier = @"plannerCell";
    PlannerCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[PlannerCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    cell.nameLabel.text = [listArray objectAtIndex:indexPath.row];
    cell.plannerCellView.layer.cornerRadius = 2;
    cell.plannerCellView.layer.masksToBounds = NO;
    cell.plannerCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.plannerCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.plannerCellView.layer.shadowOpacity = 0.2;
    cell.plannerCellView.layer.shadowRadius = 5;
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
    if ([segue.identifier isEqualToString:@"Planner Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        EditPlanner *detailTemplateController = segue.destinationViewController;
        detailTemplateController.plannerWeekString = [listArray objectAtIndex:selectedRowIndex.row];
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

@end
