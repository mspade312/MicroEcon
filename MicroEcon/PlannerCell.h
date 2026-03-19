//
//  PlannerCell.h
//  MicroEcon
//
//  Created by Michael Spade on 1/19/16.
//  Copyright (c) 2016 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface PlannerCell : UITableViewCell

@property (strong, nonatomic) IBOutlet UILabel *nameLabel;
@property (strong, nonatomic) IBOutlet UILabel *dateLabel;
@property (weak, nonatomic) IBOutlet UIView *plannerCellView;

@end
