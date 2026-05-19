//
//  TaskTableViewCell.h
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "Task.h"

NS_ASSUME_NONNULL_BEGIN

@interface TaskTableViewCell : UITableViewCell

@property (weak, nonatomic) IBOutlet UIView *cardView;
@property (weak, nonatomic) IBOutlet UIButton *checkboxButton;
@property (weak, nonatomic) IBOutlet UILabel *titleLabel;
@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;
@property (weak, nonatomic) IBOutlet UIView *priorityContainerView;
@property (weak, nonatomic) IBOutlet UIImageView *priorityIconImageView;
@property (weak, nonatomic) IBOutlet UILabel *priorityLabel;
@property (weak, nonatomic) IBOutlet UILabel *dateLabel;
@property (weak, nonatomic) IBOutlet UILabel *statusLabel;

@property (nonatomic, copy) void (^onCheckboxToggled)(BOOL isDone);

- (IBAction)checkboxTapped:(UIButton *)sender;
-(void)setupPriorityUI:(TaskPiriority)priority;

@end

NS_ASSUME_NONNULL_END
