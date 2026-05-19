//
//  StorageManager.m
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import "StorageManager.h"
#define TASKS_KEY @"SavedTasks"

@implementation StorageManager

+ (instancetype)sharedManager {
    static StorageManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self alloc] init];
    });
    return sharedInstance;
}

- (void)saveTasks:(NSArray<Task *> *)tasks {
    NSMutableArray *tasksDictArray = [NSMutableArray array];
        for (Task *task in tasks) {
        [tasksDictArray addObject:[task toDictionary]];
    }
        [[NSUserDefaults standardUserDefaults] setObject:tasksDictArray forKey:TASKS_KEY];
    
    [[NSUserDefaults standardUserDefaults] synchronize];
}

- (NSArray<Task *> *)loadTasks {
    NSArray *tasksDictArray = [[NSUserDefaults standardUserDefaults] objectForKey:TASKS_KEY];
    
    NSMutableArray *tasksArray = [NSMutableArray array];
    
    if (tasksDictArray != nil) {
        for (NSDictionary *dict in tasksDictArray) {
            Task *task = [[Task alloc] initWithDictionary:dict];
            [tasksArray addObject:task];
        }
    }
    
    return [tasksArray copy];
}

@end
