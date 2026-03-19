//
//  NoteCell.h
//  MicroEcon
//
//  Created by Michael Spade on 11/17/14.
//  Copyright (c) 2014 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface NoteCell : UITableViewCell

@property (strong, nonatomic) IBOutlet UILabel *nameLabel;
@property (strong, nonatomic) IBOutlet UILabel *dateLabel;
@property (weak, nonatomic) IBOutlet UIView *noteCellView;

@end
