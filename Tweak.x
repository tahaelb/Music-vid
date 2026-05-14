#import <AVFoundation/AVFoundation.h>

%hook AVAudioSession

// Hook for standard category setting
- (BOOL)setCategory:(NSString *)category withOptions:(AVAudioSessionCategoryOptions)options error:(NSError **)outError {
    // Add the 'MixWithOthers' flag to the existing options
    AVAudioSessionCategoryOptions modifiedOptions = options | AVAudioSessionCategoryOptionsMixWithOthers;
    return %orig(category, modifiedOptions, outError);
}

// Hook for extended category setting (used by newer iOS versions)
- (BOOL)setCategory:(NSString *)category mode:(NSString *)mode options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError {
    AVAudioSessionCategoryOptions modifiedOptions = options | AVAudioSessionCategoryOptionsMixWithOthers;
    return %orig(category, mode, modifiedOptions, outError);
}

%end