//
//  NotesListController.m
//  MicroEcon
//
//  Created by Michael Spade on 4/15/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "NotesListController.h"
#import "CustomBackground.h"
#import <StoreKit/StoreKit.h>
#import "NoteCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>


@interface NotesListController ()<GADBannerViewDelegate>
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation NotesListController

@synthesize fetchedResultsController = __fetchedResultsController;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize selectedNote;


-(void)viewDidLoad
{
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.rowHeight = 66.0;

    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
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
    [self.navigationController setNavigationBarHidden:NO];
    
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MicroEcon.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
    self.tabBarController.tabBar.hidden = NO;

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

- (void)setupFetchedResultsController
{
    NSString *entityName = @"Notes";
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:entityName];
    request.sortDescriptors = [NSArray arrayWithObject:[NSSortDescriptor sortDescriptorWithKey:@"date"          ascending:YES selector:@selector(localizedCaseInsensitiveCompare:)]];
    
    self.fetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:request
                                                                        managedObjectContext:self.managedObjectContext sectionNameKeyPath:nil cacheName:nil];
    [self performFetch];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Note Cell";
    
    NoteCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[NoteCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
    }
    
    Notes *note = [self.fetchedResultsController objectAtIndexPath:indexPath];
    cell.nameLabel.text = note.name;
    cell.dateLabel.text = note.date;
    
    cell.noteCellView.layer.cornerRadius = 2;
    cell.noteCellView.layer.masksToBounds = NO;
    cell.noteCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.noteCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.noteCellView.layer.shadowOpacity = 0.2;
    cell.noteCellView.layer.shadowRadius = 5;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if (@available(iOS 13.0, *)) {
        cell.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        
        [self.tableView beginUpdates];
        
        Notes *notesToDelete = [self.fetchedResultsController objectAtIndexPath:indexPath];
        [self.managedObjectContext deleteObject:notesToDelete];
        [self.managedObjectContext save:nil];
        
        [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
        [self performFetch];
        
        [self.tableView endUpdates];
    }
}


- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Add Note"])
    {
        
        
        AddNoteController *addNotesController = segue.destinationViewController;
        addNotesController.managedObjectContext = self.managedObjectContext;
    }
    else if ([segue.identifier isEqualToString:@"Edit Note"])
    {
        
        EditNoteController *reviewNotesController = segue.destinationViewController;
        reviewNotesController.managedObjectContext = self.managedObjectContext;
        
        NSIndexPath *indexPath = [self.tableView indexPathForSelectedRow];
        self.selectedNote = [self.fetchedResultsController objectAtIndexPath:indexPath];
        
        
        reviewNotesController.notes = self.selectedNote;
    }
    else {
        NSLog(@"Unidentified Segue Attempted!");
    }
}


@end
