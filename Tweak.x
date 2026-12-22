#import <UIKit/UIKit.h>
static BOOL on = YES;

%hook UIApplication
- (UIInterfaceOrientationMask)supportedInterfaceOrientationsForWindow:(UIWindow *)w {
    return on ? UIInterfaceOrientationMaskPortrait : %orig;
}
%end

%hook UIViewController
- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
    return on ? UIInterfaceOrientationMaskPortrait : %orig;
}
%end

%hook UIWindow
- (void)becomeKeyWindow {
    %orig;
    for (UIGestureRecognizer *g in self.gestureRecognizers)
        if ([g.name isEqualToString:@"rp"]) return;
    UITapGestureRecognizer *t = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(rp_toggle)];
    t.name = @"rp";
    t.numberOfTouchesRequired = 3;
    t.numberOfTapsRequired = 2;
    t.cancelsTouchesInView = NO;
    [self addGestureRecognizer:t];
}
%new
- (void)rp_toggle {
    on = !on;
    if (@available(iOS 16.0, *))
        [self.rootViewController setNeedsUpdateOfSupportedInterfaceOrientations];
    else
        [UIViewController attemptRotationToDeviceOrientation];
}
%end
