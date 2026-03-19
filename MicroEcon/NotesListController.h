//
//  NotesListController.h
//  MicroEcon
//
//  Created by Michael Spade on 4/15/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CoreDataTableController.h"
#import "Notes+CoreDataProperties.h"
#import "Notes+CoreDataClass.h"
#import "AddNoteController.h"
#import "EditNoteController.h"

@interface NotesListController :CoreDataTableController 

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;
@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) Notes *selectedNote;
@property (strong, nonatomic) id noteItem;

@property (strong, nonatomic) EditNoteController *detailNoteController;

@end
