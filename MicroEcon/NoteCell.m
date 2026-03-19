//
//  NoteCell.m
//  MicroEcon
//
//  Created by Michael Spade on 11/17/14.
//  Copyright (c) 2014 Spade Apps, LLC. All rights reserved.
//

#import "NoteCell.h"

@interface NoteCell (SubviewFrames)

@end

@implementation NoteCell
@synthesize nameLabel,dateLabel,noteCellView;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self)
        
    {
        
    }
    return self;
}

@end
