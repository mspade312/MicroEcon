//
//  Notes+CoreDataProperties.m
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//
//

#import "Notes+CoreDataProperties.h"

@implementation Notes (CoreDataProperties)

+ (NSFetchRequest<Notes *> *)fetchRequest {
	return [NSFetchRequest fetchRequestWithEntityName:@"Notes"];
}

@dynamic date;
@dynamic name;
@dynamic text;

@end
