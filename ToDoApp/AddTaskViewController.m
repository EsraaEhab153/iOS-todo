//
//  AddTaskViewController.m
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import "AddTaskViewController.h"
#import "AddTaskDelegate.h"
#import <UIKit/UIKit.h>
#import "Task.h"

@interface AddTaskViewController ()

@property (weak, nonatomic) IBOutlet UITextField *titleTextField;
@property (weak, nonatomic) IBOutlet UITextField *descriptionTextField;
@property (weak, nonatomic) IBOutlet UITextField *dateTextField;
@property (weak, nonatomic) IBOutlet UISegmentedControl *prioritySegmentedControl;

@property (nonatomic, strong) UIDatePicker *datePicker;
// 4. Save Button Action (Connect this to your Storyboard)
- (IBAction)saveTaskTapped:(UIButton *)sender;
@end

@implementation AddTaskViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.dateTextField.enabled = NO;
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:@"MMM dd, yyyy"];
    self.dateTextField.text = [formatter stringFromDate:[NSDate date]];
}




- (IBAction)saveTaskTapped:(UIButton *)sender {
    if (self.titleTextField.text.length == 0) {
        return;
    }
    
    Task *newTask = [[Task alloc] init];
    newTask.name = self.titleTextField.text;
    newTask.taskDescription = self.descriptionTextField.text;
    newTask.creationDate = [NSDate date];
    newTask.status = TaskStatusToDo;
    
    NSInteger selectedSegment = self.prioritySegmentedControl.selectedSegmentIndex;
    if (selectedSegment == 0) {
        newTask.priority = TaskPiriorityLow;
    } else if (selectedSegment == 1) {
        newTask.priority = TaskPiriorityMedium;
    } else {
        newTask.priority = TaskPiriorityHigh;
    }
    
    if ([self.delegate respondsToSelector:@selector(didAddTask:)]) {
        [self.delegate didAddTask:newTask];
    }
    
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
