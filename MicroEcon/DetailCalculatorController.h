//
//  DetailCalculatorController.h
//  MicroEcon
//
//  Created by Michael Spade on 4/12/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface DetailCalculatorController : UITableViewController<UITextFieldDelegate>

-(void)calculate;

-(IBAction)cancel:(id)sender;
-(IBAction)addText:(id)sender;

@property (strong, nonatomic) IBOutlet UITextField *text1;
@property (strong, nonatomic) IBOutlet UITextField *text2;
@property (strong, nonatomic) IBOutlet UITextField *text3;
@property (strong, nonatomic) IBOutlet UITextField *text4;
@property (strong, nonatomic) IBOutlet UITextField *text5;

@property (strong, nonatomic) IBOutlet UITextField *totalText;

@property (retain) NSString *formulaNameString;

@property (retain) NSString *cell1String;
@property (retain) NSString *cell2String;
@property (retain) NSString *cell3String;
@property (retain) NSString *cell4String;
@property (retain) NSString *cell5String;

@property (retain) NSString *totalCellString;
@property (retain) NSString *rowString;

@end
