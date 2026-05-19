//
//  TaskDetailsViewController.h
//  ToDoApp
//
//  Created by Esraa Ehab on 28/04/2026.
//

#import <UIKit/UIKit.h>
#import "Task.h"

NS_ASSUME_NONNULL_BEGIN
@protocol TaskDetailsDelegate <NSObject>
- (void)didDeleteTask:(Task *)task;
- (void)didUpdateTask;
@end

@interface TaskDetailsViewController : UIViewController
@property (nonatomic, strong) Task *selectedTask;
@property (nonatomic, weak) id<TaskDetailsDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
