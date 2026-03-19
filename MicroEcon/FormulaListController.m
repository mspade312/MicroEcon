//
//  FormulaListController.m
//  MicroEcon
//
//  Created by Michael Spade on 4/12/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "FormulaListController.h"
#import "CustomBackground.h"
#import "DetailFormulaController.h"
#import "FormulaCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface FormulaListController ()<GADBannerViewDelegate>
{
    NSArray *formulaNameList;
    NSArray *formulaList;
    NSArray *formulaDescription;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation FormulaListController


- (void)viewDidLoad
{
    [super viewDidLoad];
    self.tableView.rowHeight = 66.0;

    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    formulaNameList = [NSArray arrayWithObjects:
                       NSLocalizedString(@"Average Fixed Cost",@"Average Fixed Cost"),
                       NSLocalizedString(@"Average Revenue",@"Average Revenue"),
                       NSLocalizedString(@"Average Total Cost",@"Average Total Cost"),
                       NSLocalizedString(@"Average Total Cost",@"Average Total Cost"),
                       NSLocalizedString(@"Average Variable Cost",@"Average Variable Cost"),
                       NSLocalizedString(@"Consumer Surplus",@"Consumer Surplus"),
                       NSLocalizedString(@"Cross-price Elasticity of Demand",@"Cross-price Elasticity of Demand"),
                       NSLocalizedString(@"Income Elasticity of Demand",@"Income Elasticity of Demand"),
                       NSLocalizedString(@"Marginal Cost",@"Marginal Cost"),
                       NSLocalizedString(@"Marginal Cost",@"Marginal Cost"),
                       NSLocalizedString(@"Marginal Revenue",@"Marginal Revenue"),
                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                       NSLocalizedString(@"Producer Surplus",@"Producer Surplus"),
                       NSLocalizedString(@"Profit",@"Profit"),
                       NSLocalizedString(@"Slope",@"Slope"),
                       NSLocalizedString(@"Total Cost",@"Total Cost"),
                       NSLocalizedString(@"Total Surplus",@"Total Surplus"),nil];
    
    formulaList = [NSArray arrayWithObjects:
                   @"AFC = TFC / Q",@"AR = TR / Q",@"ATC = TC / Q",@"ATC = AFC + AVC",@"AVC = TVC / Q",@"CS = V – P",@"D = ΔQ1 / ΔP2",@"D = ΔQ / ΔI",@"MC = ΔTC / ΔQ",@"MC = ΔTVC / ΔQ",@"MR = ΔTR / ΔQ",@"D = ΔQ / ΔP",@"S = ΔQ / ΔP",@"PS = R – C",@"P = TR - TC",@"S = ΔY / ΔX",@"TC = TFC + TVC",@"TS = V – C", nil];
    
    formulaDescription = [NSArray arrayWithObjects:
                          NSLocalizedString(@"AFC = Average Fixed Cost \r TFC = Total Fixed Cost \r Q = Quantity ",@"AFC = Average Fixed Cost \r TFC = Total Fixed Cost \r Q = Quantity "),
                          NSLocalizedString(@"AR = Average Revenue \r TR = Total Revenue \r Q = Quantity ",@"AR = Average Revenue \r TR = Total Revenue \r Q = Quantity "),
                          NSLocalizedString(@"ATC = Average Total Cost \r TC = Total Cost \r Q = Quantity ",@"ATC = Average Total Cost \r TC = Total Cost \r Q = Quantity "),
                          NSLocalizedString(@"ATC = Average Total Cost \r AFC = Average Fixed Cost \r AVC = Average Variable Cost ",@"ATC = Average Total Cost \r AFC = Average Fixed Cost \r AVC = Average Variable Cost "),
                          NSLocalizedString(@"AVC = Average Variable Cost \r TVC = Total Variable Cost \r Q = Quantity ",@"AVC = Average Variable Cost \r TVC = Total Variable Cost \r Q = Quantity "),
                          NSLocalizedString(@"CS = Consumer Surplus \r V = Value to Buyers \r P = Amount Paid by Buyers",@"CS = Consumer Surplus \r V = Value to Buyers \r P = Amount Paid by Buyers"),
                          NSLocalizedString(@"D = Cross P. Elasticity of Demand \r ΔQ = % Δ in Quantity D. of Good 1 \r ΔP = % Δ in the Price of Good 2",@"D = Cross P. Elasticity of Demand \r ΔQ = % Δ in Quantity D. of Good 1 \r ΔP = % Δ in the Price of Good 2"),
                          NSLocalizedString(@"D = Income Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔI = % Δ in Income",@"D = Income Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔI = % Δ in Income"),
                          NSLocalizedString(@"MC = Marginal Cost \r ΔTC = Change in Total Cost \r ΔQ = Change in Quantity",@"MC = Marginal Cost \r ΔTC = Change in Total Cost \r ΔQ = Change in Quantity"),
                          NSLocalizedString(@"MC = Marginal Cost \r ΔTVC = Change in Total V.C. \r ΔQ = Change in Quantity ",@"MC = Marginal Cost \r ΔTVC = Change in Total V.C. \r ΔQ = Change in Quantity "),
                          NSLocalizedString(@"MR = Marginal Revenue \r ΔTR  = Change in Total Revenue \r ΔQ = Change in Quantity ",@"MR = Marginal Revenue \r ΔTR  = Change in Total Revenue \r ΔQ = Change in Quantity "),
                          NSLocalizedString(@"D = Price Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔP = % Δ in Price",@"D = Price Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔP = % Δ in Price"),
                          NSLocalizedString(@"S = Price Elasticity of Supply \r ΔQ = % Δ in Quantity Supplied \r ΔP = % Δ in Price",@"S = Price Elasticity of Supply \r ΔQ = % Δ in Quantity Supplied \r ΔP = % Δ in Price"),
                          NSLocalizedString(@"PS = Producer Surplus \r R = Amount Received by Sellers \r C = Cost of Sellers",@"PS = Producer Surplus \r R = Amount Received by Sellers \r C = Cost of Sellers"),
                          NSLocalizedString(@"P = Profit \r TR = Total Revenue \r TC = Total Cost ",@"P = Profit \r TR = Total Revenue \r TC = Total Cost "),
                          NSLocalizedString(@"S = Slope \r ΔY = Change In Y \r ΔX = Change In X",@"S = Slope \r ΔY = Change In Y \r ΔX = Change In X"),
                          NSLocalizedString(@"TC = Total Cost \r TFC = Total Fixed Cost \r TVC = Total Variable Cost",@"TC = Total Cost \r TFC = Total Fixed Cost \r TVC = Total Variable Cost"),
                          NSLocalizedString(@"TS = Total Surplus \r V = Value to Buyers \r C = Cost of Sellers",@"TS = Total Surplus \r V = Value to Buyers \r C = Cost of Sellers"),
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
    return [formulaNameList count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"formulaCell";
    FormulaCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[FormulaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    cell.nameLabel.text = [formulaNameList objectAtIndex:indexPath.row];
    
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
    if ([segue.identifier isEqualToString:@"Formula Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        DetailFormulaController *detailFormulaController = segue.destinationViewController;
        
        detailFormulaController.formulaNameString = [formulaNameList objectAtIndex:selectedRowIndex.row];
        detailFormulaController.formulaString = [formulaList objectAtIndex:selectedRowIndex.row];
        detailFormulaController.formulaDescriptionString = [formulaDescription objectAtIndex:selectedRowIndex.row];
        
    }
    
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}





- (void)next:(DetailFormulaController *)controller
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

- (void)previous:(DetailFormulaController *)controller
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
