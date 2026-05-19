//
//  EditTaskDelegate.h
//  ToDoApp
//
//  Created by Esraa Ehab on 28/04/2026.
//

#import <UIKit/UIKit.h>
#import "Task.h"

@protocol EditTaskDelegate <NSObject>
- (void)didEditTask;
@end

NS_ASSUME_NONNULL_BEGIN

@interface EditTaskViewController : UIViewController
@property (nonatomic, weak) id<EditTaskDelegate> delegate;
@property (nonatomic) Task *taskToEdit;
@end

NS_ASSUME_NONNULL_END
