//
//  CalculatorCell.h
//  MicroEcon
//
//  Created by Michael Spade on 1/22/16.
//  Copyright (c) 2016 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface CalculatorCell : UITableViewCell

@property (strong, nonatomic) IBOutlet UILabel *nameLabel;
@property (weak, nonatomic) IBOutlet UIView *formulaCellView;

@end
