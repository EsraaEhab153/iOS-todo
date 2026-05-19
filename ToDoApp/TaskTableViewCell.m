//
//  TaskTableViewCell.m
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import "TaskTableViewCell.h"
#import <UIKit/UIKit.h>
#import "Task.h"

@implementation TaskTableViewCell
- (IBAction)checkboxTapped:(UIButton *)sender {
    sender.selected = !sender.selected;
    
    if (self.onCheckboxToggled) {
        self.onCheckboxToggled(sender.selected);
    }
}
- (void)awakeFromNib {
    [super awakeFromNib];
    self.priorityContainerView.layer.cornerRadius = 8.0;
    self.priorityContainerView.clipsToBounds = YES;
    
    [self.checkboxButton setTitle:@"" forState:UIControlStateNormal];
    [self.checkboxButton setTitle:@"" forState:UIControlStateSelected];
    
    [self.checkboxButton setImage:[UIImage systemImageNamed:@"circle"] forState:UIControlStateNormal];
    
    [self.checkboxButton setImage:[UIImage systemImageNamed:@"checkmark.circle.fill"] forState:UIControlStateSelected];
}

- (void)viewDidLoad {
    // Do any additional setup after loading the view.
    self.priorityContainerView.layer.cornerRadius = 30;
    self.priorityContainerView.clipsToBounds = YES;
    
    self.cardView.layer.cornerRadius = 30;
    self.cardView.clipsToBounds = YES;
}
-(void)setupPriorityUI:(TaskPiriority)priority {
    
    switch (priority) {
        case TaskPiriorityHigh:
            self.priorityLabel.text = @"High";
            self.priorityIconImageView.image = [UIImage systemImageNamed:@"flame.fill"];
            self.priorityLabel.textColor = [UIColor systemRedColor];
            self.priorityIconImageView.tintColor = [UIColor systemRedColor];
            self.priorityContainerView.backgroundColor = [[UIColor systemRedColor] colorWithAlphaComponent:0.15];
            break;
            
        case TaskPiriorityMedium:
            self.priorityLabel.text = @"Medium";
            self.priorityIconImageView.image = [UIImage systemImageNamed:@"exclamationmark.2"];
            
            self.priorityLabel.textColor = [UIColor systemOrangeColor];
            self.priorityIconImageView.tintColor = [UIColor systemOrangeColor];
            self.priorityContainerView.backgroundColor = [[UIColor systemOrangeColor] colorWithAlphaComponent:0.15];
            break;
            
        case TaskPiriorityLow:
            self.priorityLabel.text = @"Low";
            self.priorityIconImageView.image = [UIImage systemImageNamed:@"arrow.down"];
            
            self.priorityLabel.textColor = [UIColor systemGreenColor];
            self.priorityIconImageView.tintColor = [UIColor systemGreenColor];
            self.priorityContainerView.backgroundColor = [[UIColor systemGreenColor] colorWithAlphaComponent:0.15];
            break;
    }
}

@end
