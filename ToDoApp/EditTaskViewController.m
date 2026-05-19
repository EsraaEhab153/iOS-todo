//
//  EditTaskDelegate.m
//  ToDoApp
//
//  Created by Esraa Ehab on 28/04/2026.
//

#import "EditTaskViewController.h"
#import "Task.h"


@interface EditTaskViewController ()

@property (weak, nonatomic) IBOutlet UITextField *titleTextField;
@property (weak, nonatomic) IBOutlet UITextField *descriptionTextField;
@property (weak, nonatomic) IBOutlet UITextField *dateTextField;
@property (weak, nonatomic) IBOutlet UISegmentedControl *prioritySegmentedControl;

- (IBAction)saveChangesTapped:(UIButton *)sender;
- (IBAction)backButtonTapped:(UIButton *)sender;
@end

@implementation EditTaskViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.titleTextField.text = self.taskToEdit.name;
    self.descriptionTextField.text = self.taskToEdit.taskDescription;
    
    self.dateTextField.enabled = NO;
        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        [formatter setDateFormat:@"MMM dd, yyyy"];
        self.dateTextField.text = [formatter stringFromDate:self.taskToEdit.creationDate];
    
    if (self.taskToEdit.priority == TaskPiriorityHigh) {
            self.prioritySegmentedControl.selectedSegmentIndex = 2;
    } else if (self.taskToEdit.priority == TaskPiriorityMedium) {
            self.prioritySegmentedControl.selectedSegmentIndex = 1;
        } else {
            self.prioritySegmentedControl.selectedSegmentIndex = 0;
        }
}

- (IBAction)saveChangesTapped:(UIButton *)sender {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Save Changes"
                               message:@"Are you sure you want to save these edits?"
                               preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction *saveAction = [UIAlertAction actionWithTitle:@"Save" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        
        self.taskToEdit.name = self.titleTextField.text;
        self.taskToEdit.taskDescription = self.descriptionTextField.text;
        
        NSInteger selectedSegment = self.prioritySegmentedControl.selectedSegmentIndex;
        if (selectedSegment == 0) self.taskToEdit.priority = TaskPiriorityLow;
        else if (selectedSegment == 1) self.taskToEdit.priority = TaskPiriorityMedium;
        else self.taskToEdit.priority = TaskPiriorityHigh;
        
        if ([self.delegate respondsToSelector:@selector(didEditTask)]) {
            [self.delegate didEditTask];
        }
        [self dismissViewControllerAnimated:YES completion:nil];
    }];
    
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil];
    
    [alert addAction:saveAction];
    [alert addAction:cancelAction];
    
    [self presentViewController:alert animated:YES completion:nil];
}

- (IBAction)backButtonTapped:(UIButton *)sender {
    [self dismissViewControllerAnimated:YES completion:nil];
}


@end
