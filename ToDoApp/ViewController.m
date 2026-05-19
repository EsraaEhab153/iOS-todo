//
//  ViewController.m
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import "ViewController.h"
#import "TaskTableViewCell.h"
#import "StorageManager.h"
#import "Task.h"
#import "AddTaskViewController.h"
#import "AddTaskDelegate.h"
#import "TaskDetailsViewController.h"

@interface ViewController ()<AddTaskDelegate,UISearchBarDelegate,TaskDetailsDelegate>
@property (weak, nonatomic) IBOutlet UILabel *greetingLabel;
@property (weak, nonatomic) IBOutlet UILabel *pendingTasksLabel;
@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;
@property (weak, nonatomic) IBOutlet UISegmentedControl *filterSegmentedControl;
@property (weak, nonatomic) IBOutlet UITableView *tasksTableView;
@property (weak, nonatomic) IBOutlet UIButton *addActionButton;

@property (nonatomic, strong) NSMutableArray<Task *> *tasksList;
@property (nonatomic, strong) NSMutableArray<Task *> *filteredTasksList;

@property (nonatomic, strong) NSMutableArray<Task *> *highPriorityTasks;
@property (nonatomic, strong) NSMutableArray<Task *> *mediumPriorityTasks;
@property (nonatomic, strong) NSMutableArray<Task *> *lowPriorityTasks;

@end

@implementation ViewController


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.tasksTableView.dataSource = self;
    self.tasksTableView.delegate = self;
    
    self.searchBar.delegate = self;
    
    NSArray *savedTasks = [[StorageManager sharedManager] loadTasks];
    if (savedTasks) {
        self.tasksList = [savedTasks mutableCopy];
    } else {
        self.tasksList = [[NSMutableArray alloc] init];
    }
    
    self.filteredTasksList = [[NSMutableArray alloc] init];
    [self filterTasks];
    
    self.addActionButton.layer.cornerRadius = 25;
    self.addActionButton.clipsToBounds = YES;
    
    self.highPriorityTasks = [[NSMutableArray alloc] init];
    self.mediumPriorityTasks = [[NSMutableArray alloc] init];
    self.lowPriorityTasks = [[NSMutableArray alloc] init];
    
    NSDictionary * normalTextAttributes = @{
        NSForegroundColorAttributeName:[UIColor lightGrayColor]
    };
    
    [self.filterSegmentedControl setTitleTextAttributes:normalTextAttributes forState:UIControlStateNormal];
    
    NSDictionary * selectedTextAttributes = @{
        NSForegroundColorAttributeName:[UIColor whiteColor], NSFontAttributeName:[UIFont systemFontOfSize:15 weight:UIFontWeightBold]
    };
    [self.filterSegmentedControl setTitleTextAttributes:selectedTextAttributes forState:UIControlStateSelected];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
        return 3;
    }
    return 1;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
        if (section == 0) return @"🔥 High Priority";
        if (section == 1) return @"⚡ Medium Priority";
        if (section == 2) return @"❄️ Low Priority";
    }
    return nil;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
        if (section == 0) return self.highPriorityTasks.count;
        if (section == 1) return self.mediumPriorityTasks.count;
        return self.lowPriorityTasks.count;
    }
    return self.filteredTasksList.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    TaskTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TaskCell" forIndexPath:indexPath];
    
    Task *currentTask ;
    
    if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
            if (indexPath.section == 0) {
                currentTask = self.highPriorityTasks[indexPath.row];
            } else if (indexPath.section == 1) {
                currentTask = self.mediumPriorityTasks[indexPath.row];
            } else {
                currentTask = self.lowPriorityTasks[indexPath.row];
            }
        } else {
            currentTask = self.filteredTasksList[indexPath.row];
        }
    
    cell.titleLabel.text = currentTask.name;
    cell.descriptionLabel.text = currentTask.taskDescription;
    
    [cell setupPriorityUI:currentTask.priority];
    
    cell.checkboxButton.selected = (currentTask.status == TaskPiriorityDone);
    
    cell.onCheckboxToggled = ^(BOOL isDone) {
        currentTask.status = isDone ? TaskPiriorityDone : TaskStatusToDo;
        [[StorageManager sharedManager] saveTasks:self.tasksList];
        [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    };
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:@"MMM dd"];
    
    if (currentTask.creationDate) {
        cell.dateLabel.text = [formatter stringFromDate:currentTask.creationDate];
    } else {
        cell.dateLabel.text = @"-";
    }
    
    switch (currentTask.status) {
        case TaskStatusToDo:
            cell.statusLabel.text = @"To Do";
            cell.statusLabel.textColor = [UIColor darkGrayColor];
            break;
            
        case TaskPiriorityInProgress:
            cell.statusLabel.text = @"In Progress";
            cell.statusLabel.textColor = [UIColor systemBlueColor];
            break;
            
        case TaskPiriorityDone:
            cell.statusLabel.text = @"Done";
            cell.statusLabel.textColor = [UIColor systemGreenColor];
            break;
    }
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 130;
}

- (IBAction)addButtonTapped:(id)sender {
    AddTaskViewController *addVC = [self.storyboard instantiateViewControllerWithIdentifier:@"AddTaskVC"];
    addVC.delegate = self;
    addVC.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:addVC animated:YES completion:nil];
}

- (void)didAddTask:(Task *)task {
    [self.tasksList addObject:task];
    [[StorageManager sharedManager] saveTasks:self.tasksList];
    [self filterTasks];
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath {
    Task *currentTask;
        if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
            if (indexPath.section == 0) currentTask = self.highPriorityTasks[indexPath.row];
            else if (indexPath.section == 1) currentTask = self.mediumPriorityTasks[indexPath.row];
            else currentTask = self.lowPriorityTasks[indexPath.row];
        } else {
            currentTask = self.filteredTasksList[indexPath.row];
        }
    NSMutableArray *actions = [NSMutableArray array];
    
    if (currentTask.status == TaskStatusToDo) {
        UIContextualAction *inProgressAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleNormal title:@"In Progress" handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
            
            currentTask.status = TaskPiriorityInProgress;
            [[StorageManager sharedManager] saveTasks:self.tasksList];
            
            [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationAutomatic];
            
            completionHandler(YES);
        }];
        
        inProgressAction.backgroundColor = [UIColor systemBlueColor];
        [actions addObject:inProgressAction];
    }
    UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:actions];
    config.performsFirstActionWithFullSwipe = NO;
    
    return config;
}

- (void)filterTasks {
    [self.filteredTasksList removeAllObjects];
    [self.highPriorityTasks removeAllObjects];
    [self.mediumPriorityTasks removeAllObjects];
    [self.lowPriorityTasks removeAllObjects];
    
    NSString *cleanedText = [self.searchBar.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    NSString *searchText = cleanedText.lowercaseString;
    
    NSInteger selectedSegment = self.filterSegmentedControl.selectedSegmentIndex;
    
    for (Task *task in self.tasksList) {
        BOOL matchesSearch = (searchText.length == 0) || [task.name.lowercaseString containsString:searchText];
        if (!matchesSearch) continue;
        if (selectedSegment == 4) {
            if (task.priority == TaskPiriorityHigh) {
                [self.highPriorityTasks addObject:task];
            } else if (task.priority == TaskPiriorityMedium) {
                [self.mediumPriorityTasks addObject:task];
            } else {
                [self.lowPriorityTasks addObject:task];
            }
        }
        else {
            BOOL matchesSegment = NO;
            if (selectedSegment == 0) matchesSegment = YES;
            else if (selectedSegment == 1) matchesSegment = (task.status == TaskStatusToDo);
            else if (selectedSegment == 2) matchesSegment = (task.status == TaskPiriorityInProgress);
            else if (selectedSegment == 3) matchesSegment = (task.status == TaskPiriorityDone);
            
            if (matchesSegment) {
                [self.filteredTasksList addObject:task];
            }
        }
    }
    if (self.filteredTasksList.count == 0) {
        if(selectedSegment!=4){
            UIImageView *emptyImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"cart"]];
            emptyImageView.contentMode = UIViewContentModeScaleAspectFit;
            self.tasksTableView.backgroundView = emptyImageView;
        }
    } else {
        self.tasksTableView.backgroundView = nil;
    }
    
    [self.tasksTableView reloadData];
}


- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    [self filterTasks];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [searchBar resignFirstResponder];
}

- (IBAction)segmentChanged:(UISegmentedControl *)sender {
    [self filterTasks];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    Task *clickedTask;
    if (self.filterSegmentedControl.selectedSegmentIndex == 4) {
        if (indexPath.section == 0) clickedTask = self.highPriorityTasks[indexPath.row];
        else if (indexPath.section == 1) clickedTask = self.mediumPriorityTasks[indexPath.row];
        else clickedTask = self.lowPriorityTasks[indexPath.row];
    } else {
        clickedTask = self.filteredTasksList[indexPath.row];
    }
    
    TaskDetailsViewController *detailsVC = [self.storyboard instantiateViewControllerWithIdentifier:@"TaskDetailsVC"];
    
    detailsVC.selectedTask = clickedTask;
    detailsVC.delegate = self;
    
    detailsVC.modalPresentationStyle = UIModalPresentationFullScreen;
    [self presentViewController:detailsVC animated:YES completion:nil];
}


- (void)didDeleteTask:(Task *)task {
    [self.tasksList removeObject:task];
    [[StorageManager sharedManager] saveTasks:self.tasksList];
    [self filterTasks];
}

- (void)didUpdateTask {
    [[StorageManager sharedManager] saveTasks:self.tasksList];
    [self filterTasks];
}

@end
