#define SDL_MAIN_HANDLED
#include <SDL.h>
#include <SDL_system.h>
#import <UIKit/UIKit.h>

#include "ios.h"

static int game_argc;
static char** game_argv;
static __weak UIWindowScene* window_scene;
static __weak UIWindow* game_window;

static void SDLCALL idle_timer_changed(void*, const char*, const char*, const char* value) {
    [UIApplication sharedApplication].idleTimerDisabled = value && value[0] != '0';
}

bool attach_ios_window(void* native_window) {
    UIWindow* window = (__bridge UIWindow*)native_window;
    UIWindowScene* scene = window_scene;
    if (!window || !scene) {
        return false;
    }

    window.windowScene = scene;
    window.frame = scene.coordinateSpace.bounds;
    game_window = window;
    return true;
}

@interface RecompAppDelegate : UIResponder <UIApplicationDelegate>
@end

@implementation RecompAppDelegate
@end

@interface RecompSceneDelegate : UIResponder <UIWindowSceneDelegate>
@end

@implementation RecompSceneDelegate

- (void)scene:(UIScene*)scene willConnectToSession:(UISceneSession*)session options:(UISceneConnectionOptions*)options {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }

    window_scene = (UIWindowScene*)scene;
    if (game_window) {
        attach_ios_window((__bridge void*)game_window);
        [game_window makeKeyAndVisible];
        return;
    }

    static bool started = false;
    if (!started) {
        started = true;
        [self performSelector:@selector(runGame) withObject:nil afterDelay:0.0];
    }
}

- (void)runGame {
    [[NSFileManager defaultManager] changeCurrentDirectoryPath:[NSBundle mainBundle].resourcePath];
    SDL_SetMainReady();
    SDL_AddHintCallback(SDL_HINT_IDLE_TIMER_DISABLED, idle_timer_changed, nullptr);

    SDL_iOSSetEventPump(SDL_TRUE);
    SDL_main(game_argc, game_argv);
    SDL_iOSSetEventPump(SDL_FALSE);
    SDL_DelHintCallback(SDL_HINT_IDLE_TIMER_DISABLED, idle_timer_changed, nullptr);
}

- (void)scene:(UIScene*)scene openURLContexts:(NSSet<UIOpenURLContext*>*)contexts {
    if (SDL_GetEventState(SDL_DROPFILE) != SDL_ENABLE) {
        return;
    }

    for (UIOpenURLContext* context in contexts) {
        SDL_Event event{};
        event.type = SDL_DROPBEGIN;
        if (SDL_PushEvent(&event) <= 0) {
            continue;
        }

        event = {};
        event.type = SDL_DROPFILE;
        const char* path = context.URL.isFileURL ? context.URL.fileSystemRepresentation : context.URL.absoluteString.UTF8String;
        event.drop.file = SDL_strdup(path);
        if (SDL_PushEvent(&event) < 0) {
            SDL_free(event.drop.file);
        }

        event = {};
        event.type = SDL_DROPCOMPLETE;
        SDL_PushEvent(&event);
    }
}

@end

int main(int argc, char** argv) {
    @autoreleasepool {
        game_argc = argc;
        game_argv = argv;
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([RecompAppDelegate class]));
    }
}
