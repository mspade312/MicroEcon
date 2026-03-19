//
//  DetailFormulaController.h
//  MicroEcon
//
//  Created by Michael Spade on 4/12/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class DetailFormulaController;

@protocol DetailFormulaControllerDelegate <NSObject>

- (void)next:(DetailFormulaController *)controller;
- (void)previous:(DetailFormulaController *)controller;

@end

@interface DetailFormulaController : UITableViewController

@property (nonatomic, weak) id <DetailFormulaControllerDelegate> delegate;

- (IBAction)nextButton:(id)sender;
- (IBAction)previousButton:(id)sender;
- (IBAction)cancel:(id)sender;

@property (retain) NSString *formulaNameString;
@property (retain) NSString *formulaString;
@property (retain) NSString *formulaDescriptionString;

@end
