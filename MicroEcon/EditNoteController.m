//
//  EditNoteController.m
//  MicroEcon
//
//  Created by Michael Spade on 4/15/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "EditNoteController.h"
#import "AddNoteController.h"
#import "NotesListController.h"
#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface EditNoteController ()<GADBannerViewDelegate>
@property (nonatomic, retain) NSTimer *timer;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation EditNoteController

@synthesize notesWebView;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize notes;
@synthesize titleText,docToolbar,bold,italic,underline,timer;//Update
@synthesize fileButton,editButton,fontButton,fontSizeButton,leftButton,centerButton,rightButton,highlightButton;//Update


- (void)viewDidLoad
{
    [super viewDidLoad];
    [bold setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Georgia-Bold" size:19.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [italic setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Georgia-Italic" size:19.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [underline setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Georgia-Bold" size:19.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [fileButton setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Helvetica-Bold" size:15.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [editButton setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Helvetica-Bold" size:15.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [highlightButton setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Helvetica-Bold" size:15.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    [fontButton setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Helvetica-Bold" size:15.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    self.navigationItem.hidesBackButton = YES;
    self.titleText.text = self.notes.name;
    titleText.delegate = self;
    if (@available(iOS 13.0, *)) {
        self.titleText.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    docToolbar.hidden = NO;
    [fontSizeButton setTitle:@"  12  "];
    [fontSizeButton setTitleTextAttributes:[NSDictionary dictionaryWithObjectsAndKeys: [UIFont fontWithName:@"Courier-Bold" size:17.0], NSFontAttributeName,nil] forState:UIControlStateNormal];
    NSString *textString = @"New Note";
    NSString *htmlCombinedString = [NSString stringWithFormat:
                                    @"<html>"
                                    "<script type=\"text/css\">"
                                    "</script>"
                                    "<body>"
                                    "<div id=\"content\" contenteditable=\"true\" style=\"font-family:Times New Roman ;font-size: 12pt ; font-style: normal\"> <p>%@"
                                    "</div>"
                                    "</body>"
                                    "</html>",textString];
    if (notes.text ==nil)
    {
        [notesWebView loadHTMLString:htmlCombinedString baseURL:nil];
    }
    else
    {
        [notesWebView loadHTMLString:notes.text baseURL:nil];
    }
    timer = [NSTimer scheduledTimerWithTimeInterval:0.1 target:self selector:@selector(checkSection) userInfo:nil repeats:YES];
}

- (void)checkSection
{
    BOOL boldEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('Bold')"] boolValue];
    BOOL italicEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('Italic')"] boolValue];
    BOOL underlineEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('Underline')"] boolValue];
    BOOL leftEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('justifyLeft')"] boolValue];
    BOOL centerEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('justifyCenter')"] boolValue];
    BOOL rightEnabled = [[notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandState('justifyRight')"] boolValue];
    if (boldEnabled)
    {
        bold.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        bold.tintColor = [UIColor whiteColor];
    }
    if (italicEnabled)
    {
        italic.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        italic.tintColor = [UIColor whiteColor];
    }
    if (underlineEnabled)
    {
        underline.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        underline.tintColor = [UIColor whiteColor];
    }
    if (leftEnabled)
    {
        leftButton.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        leftButton.tintColor = [UIColor whiteColor];
    }
    if (centerEnabled)
    {
        centerButton.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        centerButton.tintColor = [UIColor whiteColor];
    }
    if (rightEnabled)
    {
        rightButton.tintColor = [UIColor colorWithRed:103.0/255.0 green:172.0/255.0 blue:255.0/255.0 alpha:1.0];
    }
    else
    {
        rightButton.tintColor = [UIColor whiteColor];
    }
    NSString *fontSize = [notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandValue('fontSize')"];
    if (fontSize.intValue == 2)
    {
        fontSizeButton.title = @"10";
    }
    else if (fontSize.intValue == 3)
    {
        fontSizeButton.title = @"12";
    }
    else if (fontSize.intValue == 5)
    {
        fontSizeButton.title = @"18";
    }
    else if (fontSize.intValue == 6)
    {
        fontSizeButton.title = @"24";
    }
    else if (fontSize.intValue == 7)
    {
        fontSizeButton.title = @"36";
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

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField {
    
    if (theTextField == theTextField)
    {
        [theTextField resignFirstResponder];
    }
    return NO;
}


#pragma mark - Action Buttons

- (IBAction)save:(id)sender
{
    [self quickSaveButton];
}

-(IBAction)emailButton:(id)sender
{
    [self emailButton];
}

- (IBAction)showDocToolbar:(id)sender
{
    if (self.docToolbar.hidden == YES)
    {
        self.docToolbar.hidden = NO;
    }
    else if (self.docToolbar.hidden == NO)
    {
        self.docToolbar.hidden = YES;
    }
}

-(IBAction)leftButton:(id)sender
{
    [self justifyLeft];
}
-(IBAction)centerButton:(id)sender
{
    [self justifyCenter];
}
-(IBAction)rightButton:(id)sender
{
    [self justifyRight];
}

- (IBAction)bold:(id)sender
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand(\"Bold\")"];
}

- (IBAction)italic:(id)sender
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand(\"Italic\")"];
}

- (IBAction)underline:(id)sender
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand(\"Underline\")"];
}

- (IBAction)selectFontSize:(id)sender
{
    UIAlertController *actionSheet = [UIAlertController alertControllerWithTitle:@"Font Size" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        // Cancel button tappped do nothing.
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"10" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self fontSize10];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"12" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self fontSize12];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"18" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self fontSize18];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"24" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self fontSize24];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"36" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self fontSize10];
    }]];
    
    actionSheet.popoverPresentationController.barButtonItem = self.fontSizeButton;
    actionSheet.popoverPresentationController.sourceView = self.view;
    
    [self presentViewController:actionSheet animated:YES completion:nil];
}

-(IBAction)selectFont:(id)sender
{
    UIAlertController *actionSheet = [UIAlertController alertControllerWithTitle:@"Select Font" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        // Cancel button tappped do nothing.
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Arial" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Arial";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Courier" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Courier";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
        
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Georgia" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Georgia";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Helvetica" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Helvetica";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
        
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Times New Roman" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Times New Roman";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Verdana" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        
        NSString *selectedButtonTitle = @"Verdana";
        selectedButtonTitle = [selectedButtonTitle lowercaseString];
        [self.notesWebView stringByEvaluatingJavaScriptFromString:[NSString stringWithFormat:@"document.execCommand('fontName', false, '%@')", selectedButtonTitle]];
    }]];
    
    actionSheet.popoverPresentationController.barButtonItem = self.fontButton;
    actionSheet.popoverPresentationController.sourceView = self.view;
    
    [self presentViewController:actionSheet animated:YES completion:nil];
}

-(IBAction)editButton:(id)sender
{
    UIAlertController *actionSheet = [UIAlertController alertControllerWithTitle:@"Edit" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        // Cancel button tappped do nothing.
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Undo" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self undoButton];
        
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Redo" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self redoButton];
        
        
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Select All" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self selectAllButton];
        
    }]];
    
    actionSheet.popoverPresentationController.barButtonItem = self.editButton;
    actionSheet.popoverPresentationController.sourceView = self.view;
    
    [self presentViewController:actionSheet animated:YES completion:nil];
}
-(IBAction)highlight:(id)sender
{
    NSString *currentColor = [notesWebView stringByEvaluatingJavaScriptFromString:@"document.queryCommandValue('backColor')"];
    if ([currentColor isEqualToString:@"rgb(255, 255, 0)"]) {
        [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('backColor', false, 'white')"];
    }
    else
    {
        [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('backColor', false, 'yellow')"];
    }
}

-(IBAction)fileButton:(id)sender
{
    UIAlertController *actionSheet = [UIAlertController alertControllerWithTitle:@"File" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        // Cancel button tappped do nothing.
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Save" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self saveButton];
    }]];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Save As" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self saveAsAction];
    }]];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Email" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self emailButton];
    }]];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Email (.docx)" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self emailDocButton];
    }]];
    
    actionSheet.popoverPresentationController.barButtonItem = self.fileButton;
    actionSheet.popoverPresentationController.sourceView = self.view;
    
    [self presentViewController:actionSheet animated:YES completion:nil];
}

#pragma mark - File

- (void)quickSaveButton
{
    NSString *htmlString = [notesWebView stringByEvaluatingJavaScriptFromString:
                            @"document.getElementsByTagName('html')[0].outerHTML"];
    [self.notes setText:htmlString];
    [self.notes setName:titleText.text];
    [self.managedObjectContext save:nil];
    [notesWebView endEditing:YES];
}

- (void)saveButton
{
    NSString *htmlString = [notesWebView stringByEvaluatingJavaScriptFromString:
                            @"document.getElementsByTagName('html')[0].outerHTML"];
    [self.notes setText:htmlString];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"MM-dd-yyyy"];
    NSDate *date = [NSDate date];
    NSString *formattedDateString = [dateFormatter stringFromDate:date];
    notes.date = formattedDateString;
    [self.notes setDate:formattedDateString];
    [self.notes setName:titleText.text];
    [self.managedObjectContext save:nil];
}

-(void)saveAsAction
{
    AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
    NSManagedObjectContext* context = appDelegate.managedObjectContext;
    Notes *note = [NSEntityDescription insertNewObjectForEntityForName:@"Notes"
                                                inManagedObjectContext:context];
    note.name = titleText.text;
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"MM-dd-yyyy"];
    NSDate *date = [NSDate date];
    NSString *formattedDateString = [dateFormatter stringFromDate:date];
    note.date = formattedDateString;
    NSString *htmlString = [notesWebView stringByEvaluatingJavaScriptFromString:
                            @"document.getElementsByTagName('html')[0].outerHTML"];
    note.text = htmlString;
    [self.managedObjectContext save:nil];
}

-(void)cancelButton
{
    [self.managedObjectContext save:nil];
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)close:(id)sender
{
    UIAlertController *alertVC = [UIAlertController alertControllerWithTitle:@"Quit" message:@"Are You Sure You Want To Quit?" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *okAction = [UIAlertAction
                               actionWithTitle:NSLocalizedString(@"YES", @"OK action")
                               style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                               {
                                   [self.navigationController popViewControllerAnimated:YES];
                               }];
    
    [alertVC addAction:okAction];
    UIAlertAction *cancelAction = [UIAlertAction
                                   actionWithTitle:NSLocalizedString(@"NO", @"Cancel action")
                                   style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                   {
                                   }];
    
    [alertVC addAction:cancelAction];
    [self presentViewController:alertVC animated:YES completion:nil];
}


- (void)emailButton
{
    Class mailClass = (NSClassFromString(@"MFMailComposeViewController"));
    if (mailClass !=nil)
    {
        if ([mailClass canSendMail])
        {
            [self displayMailSheet];
        }
        
        else {
            UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
            
            UIAlertAction *cancelAction = [UIAlertAction
                                           actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                           style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                           {
                                           }];
            
            [error addAction:cancelAction];
            [self presentViewController:error animated:YES completion:nil];
        }
    }
    else {
        UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
        
        UIAlertAction *cancelAction = [UIAlertAction
                                       actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                       style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                       {
                                       }];
        
        [error addAction:cancelAction];
        [self presentViewController:error animated:YES completion:nil];
    }
}

- (void) displayMailSheet
{
    NSString *htmlString = [notesWebView stringByEvaluatingJavaScriptFromString:
                            @"document.getElementsByTagName('html')[0].outerHTML"];
    MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
    picker.mailComposeDelegate = self;
    NSArray *toRecipients = [NSArray arrayWithObject: @""];
    [picker setToRecipients:toRecipients];
    [picker setSubject:@""];
    [picker setMessageBody:htmlString isHTML:YES];
    [self presentViewController:picker animated:YES completion:nil];
}

-(void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void) emailDocButton
{
    Class mailClass = (NSClassFromString(@"MFMailComposeViewController"));
    if (mailClass !=nil)
    {
        if ([mailClass canSendMail])
        {
            [self displayMailSheet];
        }
        
        else {
            UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
            
            UIAlertAction *cancelAction = [UIAlertAction
                                           actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                           style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                           {
                                           }];
            
            [error addAction:cancelAction];
            [self presentViewController:error animated:YES completion:nil];
        }
    }
    else {
        UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
        
        UIAlertAction *cancelAction = [UIAlertAction
                                       actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                       style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                       {
                                       }];
        
        [error addAction:cancelAction];
        [self presentViewController:error animated:YES completion:nil];
    }
}

- (void) displayMailSheet2
{
    MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
    picker.mailComposeDelegate = self;
    NSArray *toRecipients = [NSArray arrayWithObject: @""];
    [picker setToRecipients:toRecipients];
    [picker setSubject:@""];
    [picker setMessageBody:@"" isHTML:YES];
    NSString *htmlString = [notesWebView stringByEvaluatingJavaScriptFromString:
                            @"document.getElementsByTagName('html')[0].outerHTML"];
    NSData *data = [[NSData alloc] initWithData:[htmlString dataUsingEncoding:NSASCIIStringEncoding]];
    [picker addAttachmentData:data mimeType:@"text/docx" fileName:[NSString stringWithFormat:@"%@.docx",self.notes.name]];
    [self presentViewController:picker animated:YES completion:nil];
}

#pragma mark - Edit

-(void)undoButton
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('undo')"];
}

-(void)redoButton
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('redo')"];
}

-(void)selectAllButton
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('selectAll')"];
}

#pragma mark - Format

- (void)justifyLeft
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('justifyLeft')"];
}
- (void)justifyCenter
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('justifyCenter')"];
}
- (void)justifyRight
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('justifyRight')"];
}

-(IBAction)spacingButton:(id)sender
{
    UIAlertController *actionSheet = [UIAlertController alertControllerWithTitle:@"Line Spacing" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        // Cancel button tappped do nothing.
    }]];
    
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Single" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self spaceOne];
    }]];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"1.5" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self spaceOneAndHalf];
    }]];
    [actionSheet addAction:[UIAlertAction actionWithTitle:@"Double" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self spaceDouble];
    }]];
    
    actionSheet.popoverPresentationController.barButtonItem = self.spacingButton;
    actionSheet.popoverPresentationController.sourceView = self.view;
    
    [self presentViewController:actionSheet animated:YES completion:nil];
}

- (void)spaceOne
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.body.style.lineHeight = '1'"];
}

- (void)spaceOneAndHalf
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.body.style.lineHeight = '1.5'"];
}

- (void)spaceDouble
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.body.style.lineHeight = '2'"];
}

#pragma mark - Font Sizes

//Font Sizes
/*
 '1' = 7.5pt
 '2' = 10pt
 '3' = 12pt
 '4' = 13.5pt
 '5' = 18pt
 '6' = 24pt
 '7' = 36pt
 */
- (void)fontSize10
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('fontSize', false, '2')"];
    [fontSizeButton setTitle:@"  10  "];
}
- (void)fontSize12
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('fontSize', false, '3')"];
    [fontSizeButton setTitle:@"  12  "];
}
- (void)fontSize18
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('fontSize', false, '5')"];
    [fontSizeButton setTitle:@"  18  "];
}
- (void)fontSize24
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('fontSize', false, '6')"];
    [fontSizeButton setTitle:@"  24  "];
}
- (void)fontSize36
{
    [notesWebView stringByEvaluatingJavaScriptFromString:@"document.execCommand('fontSize', false, '7')"];
    [fontSizeButton setTitle:@"  36  "];
}

@end
