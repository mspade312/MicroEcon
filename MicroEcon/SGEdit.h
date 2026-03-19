//
//  SGEdit.h
//  MicroEcon
//
//  Created by Michael Spade on 11/29/18.
//  Copyright © 2018 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "StudyGuide+CoreDataProperties.h"
#import "StudyGuide+CoreDataClass.h"

@interface SGEdit : UITableViewController<UITextViewDelegate>

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) StudyGuide *topic;

@end
