//
//  SGList.h
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CoreDataTableController.h"
#import "StudyGuide+CoreDataProperties.h"
#import "StudyGuide+CoreDataClass.h"
#import "SGAdd.h"
#import "SGEdit.h"

@interface SGList : CoreDataTableController

@property (retain) NSString *guideTestString;
@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;
@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) StudyGuide *selectedTopic;

@end
