//
//  StudyGuide+CoreDataProperties.h
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//
//

#import "StudyGuide+CoreDataClass.h"


NS_ASSUME_NONNULL_BEGIN

@interface StudyGuide (CoreDataProperties)

+ (NSFetchRequest<StudyGuide *> *)fetchRequest;

@property (nullable, nonatomic, copy) NSString *question;
@property (nullable, nonatomic, copy) NSString *course;
@property (nullable, nonatomic, copy) NSString *date;
@property (nullable, nonatomic, copy) NSString *answer;
@property (nullable, nonatomic, copy) NSString *type1;
@property (nullable, nonatomic, copy) NSString *type2;
@property (nullable, nonatomic, copy) NSString *type3;

@end

NS_ASSUME_NONNULL_END
