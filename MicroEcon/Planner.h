//
//  Planner.h
//  MicroEcon
//
//  Created by Michael Spade on 7/8/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>


@interface Planner : NSManagedObject

@property (nonatomic, retain) NSString * name;
@property (nonatomic, retain) NSString * time;
@property (nonatomic, retain) NSString * monday;
@property (nonatomic, retain) NSString * tuesday;
@property (nonatomic, retain) NSString * wednesday;
@property (nonatomic, retain) NSString * thursday;
@property (nonatomic, retain) NSString * friday;
@property (nonatomic, retain) NSString * saturday;
@property (nonatomic, retain) NSString * sunday;

@end
