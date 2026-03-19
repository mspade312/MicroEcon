//
//  MainSettings.m
//  MicroEcon
//
//  Created by Michael Spade on 5/23/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "MainSettings.h"
#import "CustomBackground.h"
#import "InAppController.h"

@interface MainSettings ()
{
    NSArray *settingsList,*itemList1;
}

@end

@implementation MainSettings

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    settingsList = [NSArray arrayWithObjects:
                    @"Remove Ads",
                    nil];
    itemList1 = [NSArray arrayWithObjects:
                 @"Remove Ads : $0.99",
                 nil];
    
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return [settingsList count];
}
-(NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return [settingsList objectAtIndex:section];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if (section == 0)
    {
        return [itemList1 count];
    }
    else
    {
        return [itemList1 count];
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"settingsCell"];
    switch (indexPath.section)
    {
        case 0:
            switch (indexPath.row)
        {
            case 0:
                cell.textLabel.text = @"Remove Ads : $0.99";
                break;
        }
            break;
    }
    
    cell.textLabel.textColor = [UIColor blackColor];
    cell.backgroundColor = [UIColor whiteColor];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    if (indexPath.section == 0)
    {
        if (indexPath.row == 0)
        {
            [self performSegueWithIdentifier:@"Ads Segue" sender:self];
        }
    }
}

- (IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}



@end
