//
//  AddTaskDelegate.h
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//
#import "Task.h"
#ifndef AddTaskDelegate_h
#define AddTaskDelegate_h
@protocol AddTaskDelegate <NSObject>
- (void)didAddTask:(Task *)task;
@end

#endif /* AddTaskDelegate_h */
