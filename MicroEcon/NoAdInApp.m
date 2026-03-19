//
//  NoAdInApp.m
//  MicroEcon
//
//  Created by Michael Spade on 5/23/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "NoAdInApp.h"

@implementation NoAdInApp

+ (NoAdInApp *)sharedInstance
{
    static dispatch_once_t once;
    static NoAdInApp * sharedInstance;
    dispatch_once(&once, ^{
        NSSet * productIdentifiers = [NSSet setWithObjects: @"SpadeApps.MicroEcon.RemoveAds", nil];
        sharedInstance = [[self alloc] initWithProductIdentifiers:productIdentifiers];
    });
    return sharedInstance;
}


@end

