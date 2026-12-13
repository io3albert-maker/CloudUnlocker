#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include <stdlib.h>

static void fake_auth_method(id self, SEL _cmd, id a1, id a2, id a3, id a4, id a5, id a6, id a7, id a8) {
    NSLog(@"[Unlocker] License check bypassed");
}

__attribute__((constructor))
static void unlock_cloud_framework(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        SEL targetSel = NSSelectorFromString(@"jUgpZcHZQuo06F:nonce:oiEDAMK8YqjOD9:wgabdW2IlT5Tci:bundle:version:gOA8R5rkPSBRSu:dyOk3SPSTM2CQ0:");
        int numClasses = objc_getClassList(NULL, 0);
        if (numClasses > 0) {
            Class *classes = (Class *)malloc(sizeof(Class) * numClasses);
            numClasses = objc_getClassList(classes, numClasses);
            for (int i = 0; i < numClasses; i++) {
                Method m = class_getInstanceMethod(classes[i], targetSel);
                if (m) {
                    method_setImplementation(m, (IMP)fake_auth_method);
                }
                Method cm = class_getClassMethod(classes[i], targetSel);
                if (cm) {
                    method_setImplementation(cm, (IMP)fake_auth_method);
                }
            }
            free(classes);
        }
    });
}
