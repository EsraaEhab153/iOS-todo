//
//  Task.h
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger , TaskPiriority) {
    TaskPiriorityLow,
    TaskPiriorityMedium,
    TaskPiriorityHigh
};

typedef NS_ENUM(NSInteger , TaskStatus) {
    TaskStatusToDo,
    TaskPiriorityInProgress,
    TaskPiriorityDone
};

@interface Task : NSObject

@property NSString * name ;
@property NSString * taskDescription ;
@property TaskPiriority priority;
@property NSDate * creationDate;
@property TaskStatus status;

-(instancetype) initWithDictionary: (NSDictionary *) dictionary;
-(NSDictionary *) toDictionary ;

@end

NS_ASSUME_NONNULL_END
