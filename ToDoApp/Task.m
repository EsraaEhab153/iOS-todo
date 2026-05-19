//
//  Task.m
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import "Task.h"

@implementation Task

- (instancetype)initWithDictionary:(NSDictionary *)dictionary {
    self = [super init];
    if(self){
        _name = dictionary[@"name"];
        _taskDescription = dictionary[@"taskDiscription"];
        _priority = [dictionary[@"priority"] integerValue];
        _status = [dictionary[@"status"] integerValue];
        _creationDate = dictionary[@"creationDate"];
    }
    return self;
}


- (nonnull NSDictionary *)toDictionary {
    NSMutableDictionary * dict = [NSMutableDictionary dictionary];
    
    if(self.name){
        dict[@"name"] = self.name;
    }
    if(self.taskDescription){
        dict[@"taskDiscription"] = self.taskDescription;
    }
    if(self.creationDate){
        dict[@"creationDate"] = self.creationDate;
    }
    dict [@"priority"] = @(self.priority);
    dict [@"status"] = @(self.status);
    
    return [dict copy];
}


@end
