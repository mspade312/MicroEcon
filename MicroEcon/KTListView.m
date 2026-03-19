//
//  KTListView.m
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "KTListView.h"
#import "CustomBackground.h"
#import "FormulaCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface KTListView ()<GADBannerViewDelegate>
{
    NSArray *definitionsList;
    NSArray *definitionsDetailsList;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation KTListView

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    self.tableView.rowHeight = 66.0;

    
    definitionsList = [NSArray arrayWithObjects:
                       
                       NSLocalizedString(@"Accounting Profit",@"Accounting Profit"),
                       NSLocalizedString(@"Allocative Efficiency",@"Allocative Efficiency"),
                       NSLocalizedString(@"Average Profit",@"Average Profit"),
                       NSLocalizedString(@"Average Profit",@"Average Profit"),
                       NSLocalizedString(@"Average Total Cost",@"Average Total Cost"),
                       NSLocalizedString(@"Average Variable Cost",@"Average Variable Cost"),
                       NSLocalizedString(@"Budget Constraint",@"Budget Constraint"),
                       NSLocalizedString(@"Command Economy",@"Command Economy"),
                       NSLocalizedString(@"Consumer Equilibrium",@"Consumer Equilibrium"),
                       NSLocalizedString(@"Consumer Surplus",@"Consumer Surplus"),
                       NSLocalizedString(@"Copyright",@"Copyright"),
                       NSLocalizedString(@"Cross-price Elasticity of Demand",@"Cross-price Elasticity of Demand"),
                       NSLocalizedString(@"Deadweight Loss",@"Deadweight Loss"),
                       NSLocalizedString(@"Demand",@"Demand"),
                       NSLocalizedString(@"Demand Curve",@"Demand Curve"),
                       NSLocalizedString(@"Demand Schedule",@"Demand Schedule"),
                       NSLocalizedString(@"Deregulation",@"Deregulation"),
                       NSLocalizedString(@"Division of Labor",@"Division of Labor"),
                       NSLocalizedString(@"Economic Profit",@"Economic Profit"),
                       NSLocalizedString(@"Economics",@"Economics"),
                       NSLocalizedString(@"Economic Surplus",@"Economic Surplus"),
                       NSLocalizedString(@"Economies of Scale",@"Economies of Scale"),
                       NSLocalizedString(@"Elastic Demand",@"Elastic Demand"),
                       NSLocalizedString(@"Elastic Supply",@"Elastic Supply"),
                       NSLocalizedString(@"Elasticity",@"Elasticity"),
                       NSLocalizedString(@"Elasticity of Savings",@"Elasticity of Savings"),
                       NSLocalizedString(@"Equilibrium",@"Equilibrium"),
                       NSLocalizedString(@"Equilibrium Price",@"Equilibrium Price"),
                       NSLocalizedString(@"Equilibrium Quantity",@"Equilibrium Quantity"),
                       NSLocalizedString(@"Excess Demand",@"Excess Demand"),
                       NSLocalizedString(@"Excess Supply",@"Excess Supply"),
                       NSLocalizedString(@"Explicit Costs",@"Explicit Costs"),
                       NSLocalizedString(@"Exports",@"Exports"),
                       NSLocalizedString(@"Factors of Production",@"Factors of Production"),
                       NSLocalizedString(@"Fiscal Policy",@"Fiscal Policy"),
                       NSLocalizedString(@"Fixed Cost",@"Fixed Cost"),
                       NSLocalizedString(@"Fixed Inputs",@"Fixed Inputs"),
                       NSLocalizedString(@"Fungible",@"Fungible"),
                       NSLocalizedString(@"Globalization",@"Globalization"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"Implicit Costs",@"Implicit Costs"),
                       NSLocalizedString(@"Imports",@"Imports"),
                       NSLocalizedString(@"Income Effect",@"Income Effect"),
                       NSLocalizedString(@"Inelastic Demand",@"Inelastic Demand"),
                       NSLocalizedString(@"Inelastic Supply",@"Inelastic Supply"),
                       NSLocalizedString(@"Inferior Good",@"Inferior Good"),
                       NSLocalizedString(@"Infinite Elasticity",@"Infinite Elasticity"),
                       NSLocalizedString(@"Intellectual Property",@"Intellectual Property"),
                       NSLocalizedString(@"Interest Rate",@"Interest Rate"),
                       NSLocalizedString(@"Labor Market",@"Labor Market"),
                       NSLocalizedString(@"Law of Demand",@"Law of Demand"),
                       NSLocalizedString(@"Law of Diminishing Marginal Utility",@"Law of Diminishing Marginal Utility"),
                       NSLocalizedString(@"Law of Diminishing Returns",@"Law of Diminishing Returns"),
                       NSLocalizedString(@"Law of Supply",@"Law of Supply"),
                       NSLocalizedString(@"Legal Monopoly",@"Legal Monopoly"),
                       NSLocalizedString(@"Long-run Average Cost (LRAC) Curve",@"Long-run Average Cost (LRAC) Curve"),
                       NSLocalizedString(@"Long-run Equilibrium",@"Long-run Equilibrium"),
                       NSLocalizedString(@"Marginal Analysis",@"Marginal Analysis"),
                       NSLocalizedString(@"Marginal Cost",@"Marginal Cost"),
                       NSLocalizedString(@"Marginal Product",@"Marginal Product"),
                       NSLocalizedString(@"Marginal Profit",@"Marginal Profit"),
                       NSLocalizedString(@"Marginal Revenue",@"Marginal Revenue"),
                       NSLocalizedString(@"Marginal Utility",@"Marginal Utility"),
                       NSLocalizedString(@"Market",@"Market"),
                       NSLocalizedString(@"Microeconomics",@"Microeconomics"),
                       NSLocalizedString(@"Minimum Wage",@"Minimum Wage"),
                       NSLocalizedString(@"Monetary Policy",@"Monetary Policy"),
                       NSLocalizedString(@"Monopoly",@"Monopoly"),
                       NSLocalizedString(@"Natural Monopoly",@"Natural Monopoly"),
                       NSLocalizedString(@"Normal Good",@"Normal Good"),
                       NSLocalizedString(@"Normative Statement",@"Normative Statement"),
                       NSLocalizedString(@"Opportunity Cost",@"Opportunity Cost"),
                       NSLocalizedString(@"Opportunity Set",@"Opportunity Set"),
                       NSLocalizedString(@"Patent",@"Patent"),
                       NSLocalizedString(@"Perfect Competition",@"Perfect Competition"),
                       NSLocalizedString(@"Predatory Pricing",@"Predatory Pricing"),
                       NSLocalizedString(@"Price Ceiling",@"Price Ceiling"),
                       NSLocalizedString(@"Price Control",@"Price Control"),
                       NSLocalizedString(@"Price Elasticity",@"Price Elasticity"),
                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                       NSLocalizedString(@"Price Floor",@"Price Floor"),
                       NSLocalizedString(@"Producer Surplus",@"Producer Surplus"),
                       NSLocalizedString(@"Production Possibilities Frontier",@"Production Possibilities Frontier"),
                       NSLocalizedString(@"Productive Efficiency",@"Productive Efficiency"),
                       NSLocalizedString(@"Quantity Demanded",@"Quantity Demanded"),
                       NSLocalizedString(@"Quantity Supplied",@"Quantity Supplied"),
                       NSLocalizedString(@"Scarcity",@"Scarcity"),
                       NSLocalizedString(@"Shift in Demand",@"Shift in Demand"),
                       NSLocalizedString(@"Shift in Supply",@"Shift in Supply"),
                       NSLocalizedString(@"Short-run Average Cost (SRAC) Curve",@"Short-run Average Cost (SRAC) Curve"),
                       NSLocalizedString(@"Social Surplus",@"Social Surplus"),
                       NSLocalizedString(@"Sunk Costs",@"Sunk Costs"),
                       NSLocalizedString(@"Supply",@"Supply"),
                       NSLocalizedString(@"Supply Curve",@"Supply Curve"),
                       NSLocalizedString(@"Supply Schedule",@"Supply Schedule"),
                       NSLocalizedString(@"Surplus",@"Surplus"),
                       NSLocalizedString(@"Tax Incidence",@"Tax Incidence"),
                       NSLocalizedString(@"Total Cost",@"Total Cost"),
                       NSLocalizedString(@"Total Product",@"Total Product"),
                       NSLocalizedString(@"Total Surplus",@"Total Surplus"),
                       NSLocalizedString(@"Total Utility",@"Total Utility"),
                       NSLocalizedString(@"Trademark",@"Trademark"),
                       NSLocalizedString(@"Unitary Elasticity",@"Unitary Elasticity"),
                       NSLocalizedString(@"Usury Laws",@"Usury Laws"),
                       NSLocalizedString(@"Variable Cost",@"Variable Cost"),
                       NSLocalizedString(@"Variable Inputs",@"Variable Inputs"),
                       NSLocalizedString(@"Wage Elasticity of Labor Supply",@"Wage Elasticity of Labor Supply"),
                       NSLocalizedString(@"Zero Inelasticity",@"Zero Inelasticity"),
                       nil];
    
    definitionsDetailsList = [NSArray arrayWithObjects:
                              @"",nil];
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
    [super viewWillAppear:animated];
    
    if (!_searchController.searchBar.superview) {
        self.tableView.tableHeaderView = self.searchController.searchBar;
    }
    if (!self.searchController.active && self.searchController.searchBar.text.length == 0) {
        self.tableView.contentOffset = CGPointMake(0, CGRectGetHeight(self.searchController.searchBar.frame));
    }
    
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
    [super viewWillDisappear:animated];
    
    if (self.searchController.isActive) {
        self.searchController.active = NO;
    }
    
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
    if (self.searchController.isActive && self.searchController.searchBar.text.length > 0) {
        return self.searchResults.count;
    }
    else {
        return [definitionsList count];
    }
    return 0;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"KeyTermCell";
    FormulaCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    if (cell == nil) {
        cell = [[FormulaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    
    NSString *definitionName = @"";
    if (self.searchController.isActive && (![self.searchController.searchBar.text isEqualToString:@""])) {
        definitionName = [self.searchResults objectAtIndex:indexPath.row];
        cell.nameLabel.text = definitionName;
    }
    else {
        cell.nameLabel.text = [definitionsList objectAtIndex:indexPath.row];
    }
    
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
    NSString *detailString = [definitionsList objectAtIndex:indexPath.row];
    NSString *urlString = [detailString stringByReplacingOccurrencesOfString:@" " withString:@"+"];
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat: @"https://www.google.com/search?source=hp&ei=OnBnW9yzGcqg5wKBkLqgBg&q=%@", urlString]];
    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
}

- (BOOL)slideNavigationControllerShouldDisplayLeftMenu
{
    return YES;
}

#pragma mark - Getters / Setters

- (UISearchController *)searchController {
    if (!_searchController) {
        _searchController = [[UISearchController alloc]initWithSearchResultsController:nil];
        _searchController.searchResultsUpdater = self;
        _searchController.obscuresBackgroundDuringPresentation = NO;
        _searchController.searchBar.delegate = self;
        [_searchController.searchBar sizeToFit];
    }
    return _searchController;
}

- (NSArray *)searchResults {
    NSString *searchString = self.searchController.searchBar.text;
    if (searchString.length > 0) {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF CONTAINS[c] %@", searchString];
        return [definitionsList filteredArrayUsingPredicate:predicate];
    }
    else {
        return definitionsList;
    }
    
    return @[];
}

#pragma mark - UISearchControllerDelegate

- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    [self.tableView reloadData];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

@end
