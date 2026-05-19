//
//  TaskDetailsViewController.m
//  ToDoApp
//
//  Created by Esraa Ehab on 28/04/2026.
//

#import "TaskDetailsViewController.h"
#import "EditTaskViewController.h"
#import "Task.h"

@interface TaskDetailsViewController ()<EditTaskDelegate>


@property (weak, nonatomic) IBOutlet UILabel *taskTitleLabel;
@property (weak, nonatomic) IBOutlet UILabel *dateLabel;
@property (weak, nonatomic) IBOutlet UILabel *priorityLabel;
@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;
@property (weak, nonatomic) IBOutlet UILabel *statusLabel;
@property (weak, nonatomic) IBOutlet UIButton *checkboxButton;
@property (weak, nonatomic) IBOutlet UIButton *editButton;

- (IBAction)backButtonTapped:(UIButton *)sender;
@end

@implementation TaskDetailsViewController

- (IBAction)deleteButtonTapped:(id)sender {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Delete Task"
        message:@"Are you sure you want to delete this task? This action cannot be undone."
        preferredStyle:UIAlertControllerStyleAlert];
        
        UIAlertAction *deleteAction = [UIAlertAction actionWithTitle:@"Delete"
                                        style:UIAlertActionStyleDestructive
                                         handler:^(UIAlertAction * _Nonnull action) {
            if ([self.delegate respondsToSelector:@selector(didDeleteTask:)]) {
                [self.delegate didDeleteTask:self.selectedTask];
            }
            [self dismissViewControllerAnimated:YES completion:nil];
        }];
        
        UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"Cancel"
                                                               style:UIAlertActionStyleCancel
                                                             handler:nil];
        
        [alert addAction:deleteAction];
        [alert addAction:cancelAction];
        
        [self presentViewController:alert animated:YES completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
        self.taskTitleLabel.text = self.selectedTask.name;
        self.descriptionLabel.text = self.selectedTask.taskDescription;
        
        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        [formatter setDateFormat:@"MMM dd, yyyy"];
        if (self.selectedTask.creationDate) {
            self.dateLabel.text = [formatter stringFromDate:self.selectedTask.creationDate];
        }
        
    if (self.selectedTask.priority == TaskPiriorityHigh) {
            self.priorityLabel.text = @"High";
            self.priorityLabel.textColor = [UIColor systemRedColor];
    } else if (self.selectedTask.priority == TaskPiriorityMedium) {
            self.priorityLabel.text = @"Medium";
            self.priorityLabel.textColor = [UIColor systemOrangeColor];
        } else {
            self.priorityLabel.text = @"Low";
            self.priorityLabel.textColor = [UIColor systemGreenColor];
        }
        
        if (self.selectedTask.status == TaskStatusToDo) {
            self.statusLabel.text = @"To Do";
            self.statusLabel.textColor = [UIColor systemOrangeColor];
        } else if (self.selectedTask.status == TaskPiriorityInProgress) {
            self.statusLabel.text = @"In Progress";
            self.statusLabel.textColor = [UIColor systemBlueColor];
        } else {
            self.statusLabel.text = @"Done";
            self.statusLabel.textColor = [UIColor systemGreenColor];
        }
    
    if(self.selectedTask.status == TaskPiriorityDone){
        self.editButton.enabled = NO;
        self.editButton.alpha = 0.5;
      }
    
    }

- (IBAction)backButtonTapped:(UIButton *)sender {
    [self dismissViewControllerAnimated:YES completion:nil];
}
- (IBAction)editButtonTapped:(id)sender {
    EditTaskViewController *editVC = [self.storyboard instantiateViewControllerWithIdentifier:@"EditTaskVC"];
        editVC.taskToEdit = self.selectedTask;
        editVC.delegate = self;
        editVC.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:editVC animated:YES completion:nil];
}

- (void)didEditTask {
    self.taskTitleLabel.text = self.selectedTask.name;
    self.descriptionLabel.text = self.selectedTask.taskDescription;
    
    if (self.selectedTask.priority == TaskPiriorityHigh) {
            self.priorityLabel.text = @"High";
            self.priorityLabel.textColor = [UIColor systemRedColor];
    } else if (self.selectedTask.priority == TaskPiriorityMedium) {
            self.priorityLabel.text = @"Medium";
            self.priorityLabel.textColor = [UIColor systemOrangeColor];
        } else {
            self.priorityLabel.text = @"Low";
            self.priorityLabel.textColor = [UIColor systemGreenColor];
        }
    
    if ([self.delegate respondsToSelector:@selector(didUpdateTask)]) {
        [self.delegate didUpdateTask];
    }
}
@end
