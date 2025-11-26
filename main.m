// ####################################################
// ### A G N o S t e p  -  Desktop - by Patrick Cardona
// ### pcardona34 @ Github
// ###
// ### Thanks for the GNUstep Developers Community
// ### This is Free and Open Source software.
// ### Read License in the root directory.
// ####################################################

// ################################
// ### Memory
// ################################

#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import "Memory.h"

@interface MyAppDelegate : NSObject <NSApplicationDelegate>
@end

@implementation MyAppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    NSMenu *mainMenu = [[NSMenu alloc] initWithTitle:@"Memory"];
     
    NSMenuItem *infoMenuItem = [[NSMenuItem alloc] initWithTitle:@"Info" action:@selector(orderFrontStandardInfoPanel:) keyEquivalent:@""];
    [mainMenu addItem:infoMenuItem];
    
    NSMenuItem *quitMenuItem = [[NSMenuItem alloc] initWithTitle:@"Quit" action:@selector(terminate:) keyEquivalent:@"q"];
    [mainMenu addItem:quitMenuItem];
    
   [NSApp setMainMenu:mainMenu];
}

@end

int main(void) {
    NSAutoreleasePool *pool = [[NSAutoreleasePool alloc] init];
    
    NSApplication *app = [NSApplication sharedApplication];
    Memory *myApp = [[Memory alloc] init];
    MyAppDelegate *appDelegate = [[MyAppDelegate alloc] init];
    
    [app setDelegate:appDelegate];
    [myApp start];
    
    [app run];
    
    [pool release];
    
    return 0;
}
