#import <Foundation/Foundation.h>

// The Linux iOS toolchain does not provide compiler-rt's availability check.
__attribute__((weak, visibility("hidden")))
int __isOSVersionAtLeast(int major, int minor, int patch) {
    NSOperatingSystemVersion version = { major, minor, patch };
    return [[NSProcessInfo processInfo] isOperatingSystemAtLeastVersion:version];
}
