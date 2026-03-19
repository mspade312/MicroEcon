//
//  Notes+CoreDataProperties.h
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//
//

#import "Notes+CoreDataClass.h"


NS_ASSUME_NONNULL_BEGIN

@interface Notes (CoreDataProperties)

+ (NSFetchRequest<Notes *> *)fetchRequest;

@property (nullable, nonatomic, copy) NSString *date;
@property (nullable, nonatomic, copy) NSString *name;
@property (nullable, nonatomic, copy) NSString *text;

@end

NS_ASSUME_NONNULL_END
