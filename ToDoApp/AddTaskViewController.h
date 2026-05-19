//
//  AddTaskViewController.h
//  ToDoApp
//
//  Created by Esraa Ehab on 27/04/2026.
//

#import <UIKit/UIKit.h>
#import "AddTaskDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface AddTaskViewController : UIViewController
@property (nonatomic, weak) id<AddTaskDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
