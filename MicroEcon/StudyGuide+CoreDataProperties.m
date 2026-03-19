//
//  StudyGuide+CoreDataProperties.m
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//
//

#import "StudyGuide+CoreDataProperties.h"

@implementation StudyGuide (CoreDataProperties)

+ (NSFetchRequest<StudyGuide *> *)fetchRequest {
	return [NSFetchRequest fetchRequestWithEntityName:@"StudyGuide"];
}

@dynamic question;
@dynamic course;
@dynamic date;
@dynamic answer;
@dynamic type1;
@dynamic type2;
@dynamic type3;

@end
