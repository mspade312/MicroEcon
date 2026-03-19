//
//  DetailGraphController.h
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class DetailGraphController;
@protocol DetailGraphControllerDelegate <NSObject>
- (void)next:(DetailGraphController *)controller;
- (void)previous:(DetailGraphController *)controller;
@end

@interface DetailGraphController : UITableViewController

@property (nonatomic, weak) id <DetailGraphControllerDelegate> delegate;
@property (retain) NSString *graphNameString;
@property (retain) NSDictionary *graphImage;
@property (retain) NSString *graphDescriptionString;

@end
