//
//  GraphListController.m
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "GraphListController.h"
#import "CustomBackground.h"
#import "DetailGraphController.h"
#import "FormulaCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface GraphListController ()<GADBannerViewDelegate>
{
    NSArray *graphNameList;
    NSMutableArray *graphImageList;
    NSArray *graphDescription;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation GraphListController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.tableView.rowHeight = 66.0;

    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    
    graphNameList = [NSArray arrayWithObjects:
                     NSLocalizedString(@"Consumer Surplus",@"Consumer Surplus"),
                     NSLocalizedString(@"Industry and Firm Perfect Competition",@"Industry and Firm Perfect Competition"),
                     NSLocalizedString(@"Monopoly",@"Monopoly"),
                     NSLocalizedString(@"Negative Externalities",@"Negative Externalities"),
                     NSLocalizedString(@"Positive Externalities",@"Positive Externalities"),
                     NSLocalizedString(@"Price Ceiling",@"Price Ceiling"),
                     NSLocalizedString(@"Price Floor",@"Price Floor"),
                     NSLocalizedString(@"Producer Surplus",@"Producer Surplus"),
                     NSLocalizedString(@"Production Possibilities Curve/Frontier",@"Production Possibilities Curve/Frontier"),
                     NSLocalizedString(@"Short Run Cost Curves",@"Short Run Cost Curves"),
                     nil];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        NSDictionary *dict1 = [NSDictionary dictionaryWithObjectsAndKeys:@"CSiPad.png",@"image",nil];
        NSDictionary *dict2 = [NSDictionary dictionaryWithObjectsAndKeys:@"PComiPad.png",@"image",nil];
        NSDictionary *dict3 = [NSDictionary dictionaryWithObjectsAndKeys:@"MoiPad.png",@"image",nil];
        NSDictionary *dict4 = [NSDictionary dictionaryWithObjectsAndKeys:@"NEiPad.png",@"image",nil];
        NSDictionary *dict5 = [NSDictionary dictionaryWithObjectsAndKeys:@"PEiPad.png",@"image",nil];
        NSDictionary *dict6 = [NSDictionary dictionaryWithObjectsAndKeys:@"PCiPad.png",@"image",nil];
        NSDictionary *dict7 = [NSDictionary dictionaryWithObjectsAndKeys:@"PFiPad.png",@"image",nil];
        NSDictionary *dict8 = [NSDictionary dictionaryWithObjectsAndKeys:@"PSiPad.png",@"image",nil];
        NSDictionary *dict9 = [NSDictionary dictionaryWithObjectsAndKeys:@"PPFiPad.png",@"image",nil];
        NSDictionary *dict10 = [NSDictionary dictionaryWithObjectsAndKeys:@"SRCiPad.png",@"image",nil];
        
        graphImageList = [NSMutableArray arrayWithObjects:
                          dict1,
                          dict2,
                          dict3,
                          dict4,
                          dict5,
                          dict6,
                          dict7,
                          dict8,
                          dict9,
                          dict10,nil];
        
    }
    else
    {
        NSDictionary *dict1 = [NSDictionary dictionaryWithObjectsAndKeys:@"CSiPhone.png",@"image",nil];
        NSDictionary *dict2 = [NSDictionary dictionaryWithObjectsAndKeys:@"PComiPhone.png",@"image",nil];
        NSDictionary *dict3 = [NSDictionary dictionaryWithObjectsAndKeys:@"MoiPhone.png",@"image",nil];
        NSDictionary *dict4 = [NSDictionary dictionaryWithObjectsAndKeys:@"NEiPhone.png",@"image",nil];
        NSDictionary *dict5 = [NSDictionary dictionaryWithObjectsAndKeys:@"PEiPhone.png",@"image",nil];
        NSDictionary *dict6 = [NSDictionary dictionaryWithObjectsAndKeys:@"PCiPhone.png",@"image",nil];
        NSDictionary *dict7 = [NSDictionary dictionaryWithObjectsAndKeys:@"PFiPhone.png",@"image",nil];
        NSDictionary *dict8 = [NSDictionary dictionaryWithObjectsAndKeys:@"PSiPhone.png",@"image",nil];
        NSDictionary *dict9 = [NSDictionary dictionaryWithObjectsAndKeys:@"PPFiPhone.png",@"image",nil];
        NSDictionary *dict10 = [NSDictionary dictionaryWithObjectsAndKeys:@"SRCiPhone.png",@"image",nil];
        
        graphImageList = [NSMutableArray arrayWithObjects:
                          dict1,
                          dict2,
                          dict3,
                          dict4,
                          dict5,
                          dict6,
                          dict7,
                          dict8,
                          dict9,
                          dict10,nil];
    }
    
    
    graphDescription = [NSArray arrayWithObjects:
                        
                        NSLocalizedString(@"CS = Consumer Surplus \r S = Supply \r D = Demand \r e = Equilibrium \r P = Price \r Q = Quantity ",@"CS = Consumer Surplus \r S = Supply \r D = Demand \r e = Equilibrium \r P = Price \r Q = Quantity "),
                        
                        NSLocalizedString(@"MC = Marginal Cost \r AC = Average Cost \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity",@"MC = Marginal Cost \r AC = Average Cost \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"MC = Marginal Cost \r AC = Average Cost \r MR  = Marginal Revenue \r D = Demand \r P = Price \r Q = Quantity", @"MC = Marginal Cost \r AC = Average Cost \r MR  = Marginal Revenue \r D = Demand \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"MSC = Marginal Social Cost \r MPC = Marginal Propensity to Consume \r MSB = Marginal Social Benefit \r P = Price \r Q = Quantity",@"MSC = Marginal Social Cost \r MPC = Marginal Propensity to Consume \r MSB = Marginal Social Benefit \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"MSC = Marginal Social Cost \r MPC = Marginal Propensity to Consume \r MSB = Marginal Social Benefit \r P = Price \r Q = Quantity", @"MSC = Marginal Social Cost \r MPC = Marginal Propensity to Consume \r MSB = Marginal Social Benefit \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"C = Price Ceiling \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity",@"C = Price Ceiling \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"F = Price Floor \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity",@"F = Price Floor \r e = Equilibrium \r S = Supply \r D = Demand \r P = Price \r Q = Quantity"),
                        
                        NSLocalizedString(@"PS = Producer Surplus \r S = Supply \r D = Demand \r e = Equilibrium \r P = Price \r Q = Quantity ",@"PS = Producer Surplus \r S = Supply \r D = Demand \r e = Equilibrium \r P = Price \r Q = Quantity "),
                        
                        NSLocalizedString(@"A = Underutilization \r B, C, D = Efficient Utilization \r E = Impossible Output",@"A = Underutilization \r B, C, D = Efficient Utilization \r E = Impossible Output"),
                        
                        NSLocalizedString(@"P = Price \r Q = Quantity \r MC = Marginal Cost \r ATC = Average Total Cost \r AFC = Average Fixed Cost \r AVC = Average Variable Cost",@"P = Price \r Q = Quantity \r MC = Marginal Cost \r ATC = Average Total Cost \r AFC = Average Fixed Cost \r AVC = Average Variable Cost"),
                        nil];
    
    
    
    
    self.tableView.delegate = self;
    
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

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [graphNameList count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"graphCell";
    FormulaCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    if (cell == nil) {
        cell = [[FormulaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    cell.nameLabel.text = [graphNameList objectAtIndex:indexPath.row];
    cell.formulaCellView.layer.cornerRadius = 2;
    cell.formulaCellView.layer.masksToBounds = NO;
    cell.formulaCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.formulaCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.formulaCellView.layer.shadowOpacity = 0.2;
    cell.formulaCellView.layer.shadowRadius = 5;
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
    if ([segue.identifier isEqualToString:@"Graph Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        DetailGraphController *detailGraphController = segue.destinationViewController;
        detailGraphController.graphNameString = [graphNameList objectAtIndex:selectedRowIndex.row];
        detailGraphController.graphImage = [graphImageList objectAtIndex:selectedRowIndex.row];
        detailGraphController.graphDescriptionString = [graphDescription objectAtIndex:selectedRowIndex.row];
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

- (void)next:(DetailGraphController *)controller
{
    NSIndexPath *currentIndex = [self.tableView indexPathForSelectedRow];
    NSIndexPath *nextIndex = [NSIndexPath  indexPathForRow:currentIndex.row+1 inSection:currentIndex.section];
    NSIndexPath *returnPath = [NSIndexPath  indexPathForRow:0 inSection:currentIndex.section];
    NSUInteger tRows = [self.tableView numberOfRowsInSection:0];
    if (nextIndex.row == tRows)
    {
        [self.tableView selectRowAtIndexPath:returnPath animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    else
    {
        [self.tableView selectRowAtIndexPath:nextIndex animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    [controller viewDidLoad];
}

- (void)previous:(DetailGraphController *)controller
{
    NSIndexPath *currentIndex = [self.tableView indexPathForSelectedRow];
    NSIndexPath * previousIndex = [NSIndexPath  indexPathForRow:currentIndex.row-1 inSection:currentIndex.section];
    NSUInteger tRows = [self.tableView numberOfRowsInSection:0];
    NSIndexPath *returnPath = [NSIndexPath  indexPathForRow:tRows-1 inSection:currentIndex.section];
    if (previousIndex.row == -1)
    {
        [self.tableView selectRowAtIndexPath:returnPath animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    else
    {
        [self.tableView selectRowAtIndexPath:previousIndex animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    [controller viewDidLoad];
}

@end

