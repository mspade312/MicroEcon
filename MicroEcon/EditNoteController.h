//
//  EditNoteController.h
//  MicroEcon
//
//  Created by Michael Spade on 4/15/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Notes+CoreDataProperties.h"
#import "Notes+CoreDataClass.h"
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>

@interface EditNoteController : UIViewController <MFMailComposeViewControllerDelegate,UIActionSheetDelegate, UITextFieldDelegate,UIPrintInteractionControllerDelegate,UIWebViewDelegate>

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) Notes *notes;
@property (strong, nonatomic) IBOutlet UIWebView *notesWebView;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *bold;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *italic;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *underline;
@property (strong, nonatomic) IBOutlet UITextField *titleText;
@property (strong, nonatomic) IBOutlet UIToolbar *docToolbar;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *fileButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *editButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *formatButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *fontButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *fontSizeButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *highlightButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *spacingButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *marginButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *leftButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *centerButton;
@property (strong, nonatomic) IBOutlet UIBarButtonItem *rightButton;

@end
