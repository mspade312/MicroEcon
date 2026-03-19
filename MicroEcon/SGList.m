//
//  SGList.m
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import "SGList.h"
#import "CustomBackground.h"
#import "GuideCell.h"
#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface SGList ()<GADBannerViewDelegate>

@property (strong, nonatomic) IBOutlet UISegmentedControl *topicSelect;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *importButton;
@property (nonatomic, assign) BOOL importButtonOn;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation SGList
@synthesize fetchedResultsController = __fetchedResultsController;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize selectedTopic;

-(void)viewDidLoad
{
    self.tableView.separatorColor = [UIColor clearColor];
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        self.tableView.rowHeight = 180.0;
    }
    else
    {
        self.tableView.rowHeight = 126.0;
    }
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.navigationItem.title = self.guideTestString;
    
    if ([self.guideTestString hasSuffix:@"Midterm"])
    {
        [self.importButton setEnabled:YES];
        [self.importButton setTintColor: [UIColor whiteColor]];
    }
    else if ([self.guideTestString hasSuffix:@"Final"])
    {
        [self.importButton setEnabled:YES];
        [self.importButton setTintColor: [UIColor whiteColor]];
    }
    else
    {
        [self.importButton setEnabled:NO];
        [self.importButton setTintColor: [UIColor clearColor]];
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
    [super viewWillAppear:animated];
    [self setupFetchedResultsController];
    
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

- (void)setupFetchedResultsController
{
    NSString *entityName = @"StudyGuide";
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:entityName];
    NSString *predicateString1, *predicateString2;
    NSPredicate *predicate1, *predicate2;
    
    predicateString1 = @"English Composition";
    predicate1 = [NSPredicate predicateWithFormat:@"course == %@", predicateString1];
    
    if (self.importButtonOn == YES)
    {
        if ([self.guideTestString hasSuffix:@"Midterm"])
        {
            predicateString2 = @"Midterm";
            predicate2 = [NSPredicate predicateWithFormat:@"type2 == %@", predicateString2];
        }
        else if ([self.guideTestString hasSuffix:@"Final"])
        {
            predicateString2 = @"Final";
            predicate2 = [NSPredicate predicateWithFormat:@"type3 == %@", predicateString2];
        }
        else
        {
            predicateString2 = self.guideTestString;
            predicate2 = [NSPredicate predicateWithFormat:@"type1 == %@", predicateString2];
        }
    }
    else
    {
        predicateString2 = self.guideTestString;
        predicate2 = [NSPredicate predicateWithFormat:@"type1 == %@", predicateString2];
    }
    
    NSPredicate *predicate = [NSCompoundPredicate andPredicateWithSubpredicates:@[predicate1, predicate2]];
    
    request.predicate = predicate;
    request.sortDescriptors = [NSArray arrayWithObject:[NSSortDescriptor sortDescriptorWithKey:@"date"          ascending:YES selector:@selector(localizedCaseInsensitiveCompare:)]];
    
    AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
    NSManagedObjectContext* context = appDelegate.managedObjectContext;
    
    self.fetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:request
                                                                        managedObjectContext:context sectionNameKeyPath:nil cacheName:nil];
    [self performFetch];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"guideListCell";
    
    GuideCell *cell = [self.tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[GuideCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
    }
    StudyGuide *topic = [self.fetchedResultsController objectAtIndexPath:indexPath];
    cell.nameLabel.text = topic.question;
    cell.nameLabel.backgroundColor = [UIColor clearColor];
    cell.dateLabel.text = topic.answer;
    cell.dateLabel.backgroundColor = [UIColor clearColor];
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
    
    if (self.topicSelect.selectedSegmentIndex == 0)
    {
        cell.dateLabel.hidden = YES;
    }
    else if (self.topicSelect.selectedSegmentIndex == 1)
    {
        cell.dateLabel.hidden = NO;
    }
    else
    {
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        [self.tableView beginUpdates];
        StudyGuide *weekToDelete = [self.fetchedResultsController objectAtIndexPath:indexPath];
        
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        
        [context deleteObject:weekToDelete];
        [context save:nil];
        [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
        [self performFetch];
        [self.tableView endUpdates];
    }
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Add Guide Segue"])
    {
        SGAdd *addSGController = segue.destinationViewController;
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        addSGController.managedObjectContext = context;
        addSGController.guideTopicString = self.guideTestString;
    }
    else if ([segue.identifier isEqualToString:@"Edit Guide Segue"])
    {
        SGEdit *editSGController = segue.destinationViewController;
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        editSGController.managedObjectContext = context;
        
        NSIndexPath *indexPath = [self.tableView indexPathForSelectedRow];
        self.selectedTopic = [self.fetchedResultsController objectAtIndexPath:indexPath];
        editSGController.topic = self.selectedTopic;
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

-(void)updateView
{
    [self viewDidLoad];
}

-(IBAction)changeTopic:(id)sender
{
    [self updateView];
    [self.tableView reloadData];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)import:(id)sender
{
    if (self.importButtonOn == YES)
    {
        UIAlertController *alertVC = [UIAlertController alertControllerWithTitle:@"" message:@"" preferredStyle:UIAlertControllerStyleAlert];
        
        NSMutableAttributedString *titleString = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"Import Tests"]];
        [titleString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"HelveticaNeue-CondensedBlack" size:14.0] range:NSMakeRange(0, titleString.length)];
        [titleString addAttribute:NSForegroundColorAttributeName value:[UIColor grayColor] range:NSMakeRange(0,titleString.length)];
        [alertVC setValue:titleString forKey:@"attributedTitle"];
        
        NSMutableAttributedString *messageString = [[NSMutableAttributedString alloc] initWithString:@"This will hide your study guides from former tests."];
        [messageString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"HelveticaNeue-CondensedBlack" size:14.0] range:NSMakeRange(0, messageString.length)];
        [messageString addAttribute:NSForegroundColorAttributeName value:[UIColor blackColor] range:NSMakeRange(0,messageString.length)];
        [alertVC setValue:messageString forKey:@"attributedMessage"];
        UIAlertAction *okAction = [UIAlertAction
                                   actionWithTitle:NSLocalizedString(@"Done", @"OK action")
                                   style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                   {
                                       self.importButtonOn = NO;
                                       [self setupFetchedResultsController];
                                   }];
        [alertVC addAction:okAction];
        [self presentViewController:alertVC animated:YES completion:nil];
    }
    else
    {
        UIAlertController *alertVC = [UIAlertController alertControllerWithTitle:@"" message:@"" preferredStyle:UIAlertControllerStyleAlert];
        
        NSMutableAttributedString *titleString = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"Import Tests"]];
        [titleString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"HelveticaNeue-CondensedBlack" size:14.0] range:NSMakeRange(0, titleString.length)];
        [titleString addAttribute:NSForegroundColorAttributeName value:[UIColor grayColor] range:NSMakeRange(0,titleString.length)];
        [alertVC setValue:titleString forKey:@"attributedTitle"];
        
        NSMutableAttributedString *messageString = [[NSMutableAttributedString alloc] initWithString:@"This will import your study guides from former tests."];
        [messageString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"HelveticaNeue-CondensedBlack" size:14.0] range:NSMakeRange(0, messageString.length)];
        [messageString addAttribute:NSForegroundColorAttributeName value:[UIColor blackColor] range:NSMakeRange(0,messageString.length)];
        [alertVC setValue:messageString forKey:@"attributedMessage"];
        UIAlertAction *okAction = [UIAlertAction
                                   actionWithTitle:NSLocalizedString(@"Done", @"OK action")
                                   style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                   {
                                       self.importButtonOn = YES;
                                       [self setupFetchedResultsController];
                                   }];
        [alertVC addAction:okAction];
        [self presentViewController:alertVC animated:YES completion:nil];
    }
}

@end
