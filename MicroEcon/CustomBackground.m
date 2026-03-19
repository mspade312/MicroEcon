//
//  CustomBackground.m
//  MicroEcon
//
//  Created by Michael Spade on 8/8/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "CustomBackground.h"
#import "Common.h"

@implementation CustomBackground

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
    }
    return self;
}

-(void) drawRect: (CGRect) rect
{
    //1
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    
    UIColor * lightColor = [UIColor colorWithRed:239.0/255.0 green:239.0/255.0 blue:239.0/255.0 alpha:1.0];
    UIColor * darkColor = [UIColor colorWithRed:239.0/255.0 green:239.0/255.0 blue:239.0/255.0 alpha:1.0];
    
    CGRect paperRect = self.bounds;
    
    drawLinearGradient(context, paperRect, lightColor.CGColor, darkColor.CGColor);
    
    
}


@end
