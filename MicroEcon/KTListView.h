//
//  KTListView.h
//  MicroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface KTListView : UITableViewController <UITableViewDelegate, UITableViewDataSource,UISearchControllerDelegate, UISearchBarDelegate, UISearchResultsUpdating>

@property (nonatomic, strong) UISearchController *searchController;
@property (nonatomic, readonly) NSArray *searchResults;

@end
