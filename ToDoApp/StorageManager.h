//
//  StorageManager.h
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import <Foundation/Foundation.h>
#import "Task.h"

NS_ASSUME_NONNULL_BEGIN

@interface StorageManager : NSObject

+(instancetype) sharedManager;
-(void) saveTasks:(NSArray<Task *>*)tasks;
-(NSArray<Task *>*) loadTasks;

@end

NS_ASSUME_NONNULL_END
