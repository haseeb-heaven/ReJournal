#import <Cocoa/Cocoa.h>
#include <string.h>
#include <stdlib.h>

static NSTextView *g_text = nil;
static NSTextField *g_title = nil;
static NSTextField *g_tags = nil;
static NSTextField *g_status = nil;
static NSTableView *g_table = nil;
static NSMutableArray<NSDictionary*> *g_entries = nil;
static NSInteger g_selected = -1;

@interface EJDelegate : NSObject <NSTableViewDataSource, NSTableViewDelegate, NSTextViewDelegate>
@end

@implementation EJDelegate
- (NSInteger)numberOfRowsInTableView:(NSTableView *)tableView { return (NSInteger)g_entries.count; }
- (id)tableView:(NSTableView *)tableView objectValueForTableColumn:(NSTableColumn *)tableColumn row:(NSInteger)row {
    if (row < 0 || row >= (NSInteger)g_entries.count) return @"";
    return g_entries[(NSUInteger)row][@"title"] ?: @"";
}
- (void)tableViewSelectionDidChange:(NSNotification *)notification {
    NSInteger row = g_table.selectedRow;
    g_selected = row;
    if (row >= 0 && row < (NSInteger)g_entries.count) {
        NSDictionary *e = g_entries[(NSUInteger)row];
        [g_title setStringValue:e[@"title"] ?: @""];
        [g_tags setStringValue:e[@"tags"] ?: @""];
        [g_text setString:e[@"body"] ?: @""];
        [g_status setStringValue:@"Opened entry"];
    }
}
- (void)textDidChange:(NSNotification *)notification {
    [g_status setStringValue:@"Editing (unsaved)"];
}
@end

static EJDelegate *g_delegate = nil;

static void ensure_app(void) {
    if (g_entries) return;
    [NSApplication sharedApplication];
    [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];
    g_entries = [NSMutableArray array];
    g_delegate = [EJDelegate new];
}

static NSString *ns(const char *s) {
    if (!s) return @"";
    return [NSString stringWithUTF8String:s] ?: @"";
}

void ej_init(void) {
    ensure_app();
}

void ej_add_entry(const char *title, const char *body, const char *tags) {
    ensure_app();
    [g_entries addObject:@{@"title": ns(title), @"body": ns(body), @"tags": ns(tags)}];
}

void ej_set_status(const char *status) {
    ensure_app();
    if (g_status) [g_status setStringValue:ns(status)];
}

void ej_show_window(void) {
    @autoreleasepool {
        ensure_app();
        NSRect frame = NSMakeRect(120, 120, 1180, 760);
        NSWindow *win = [[NSWindow alloc] initWithContentRect:frame
            styleMask:(NSWindowStyleMaskTitled|NSWindowStyleMaskClosable|NSWindowStyleMaskResizable|NSWindowStyleMaskMiniaturizable)
            backing:NSBackingStoreBuffered defer:NO];
        [win setTitle:@"E-Journal (Rattle)"];
        [win setMinSize:NSMakeSize(900, 600)];

        NSView *content = [win contentView];
        CGFloat W = frame.size.width;
        CGFloat H = frame.size.height;

        NSTextField *heading = [NSTextField labelWithString:@"E-Journal"];
        [heading setFont:[NSFont systemFontOfSize:28 weight:NSFontWeightSemibold]];
        [heading setFrame:NSMakeRect(24, H-56, 200, 36)];
        [content addSubview:heading];

        NSTextField *sub = [NSTextField labelWithString:@"local-first journal  |  Rattle (rattle-mac + rattle-mpe)"];
        [sub setFont:[NSFont systemFontOfSize:13 weight:NSFontWeightRegular]];
        [sub setTextColor:[NSColor secondaryLabelColor]];
        [sub setFrame:NSMakeRect(180, H-48, 500, 20)];
        [content addSubview:sub];

        g_status = [NSTextField labelWithString:@"Ready"];
        [g_status setFont:[NSFont systemFontOfSize:13 weight:NSFontWeightMedium]];
        [g_status setTextColor:[NSColor systemOrangeColor]];
        [g_status setAlignment:NSTextAlignmentRight];
        [g_status setFrame:NSMakeRect(W-320, H-48, 280, 20)];
        [content addSubview:g_status];

        NSScrollView *scroll = [[NSScrollView alloc] initWithFrame:NSMakeRect(24, 24, 320, H-100)];
        [scroll setBorderType:NSBezelBorder];
        [scroll setHasVerticalScroller:YES];
        g_table = [[NSTableView alloc] initWithFrame:NSMakeRect(0,0,300, H-120)];
        NSTableColumn *col = [[NSTableColumn alloc] initWithIdentifier:@"title"];
        [col setTitle:@"Entries"];
        [col setWidth:300];
        [g_table addTableColumn:col];
        [g_table setHeaderView:nil];
        [g_table setDataSource:g_delegate];
        [g_table setDelegate:g_delegate];
        [g_table setFont:[NSFont systemFontOfSize:14 weight:NSFontWeightRegular]];
        [g_table setRowHeight:28];
        [scroll setDocumentView:g_table];
        [content addSubview:scroll];

        NSTextField *tLabel = [NSTextField labelWithString:@"Title"];
        [tLabel setFont:[NSFont systemFontOfSize:12 weight:NSFontWeightSemibold]];
        [tLabel setTextColor:[NSColor secondaryLabelColor]];
        [tLabel setFrame:NSMakeRect(370, H-100, 100, 16)];
        [content addSubview:tLabel];

        g_title = [[NSTextField alloc] initWithFrame:NSMakeRect(370, H-136, W-410, 30)];
        [g_title setFont:[NSFont systemFontOfSize:16 weight:NSFontWeightRegular]];
        [g_title setPlaceholderString:@"Title"];
        [content addSubview:g_title];

        NSTextField *tagLabel = [NSTextField labelWithString:@"Tags (comma separated)"];
        [tagLabel setFont:[NSFont systemFontOfSize:12 weight:NSFontWeightSemibold]];
        [tagLabel setTextColor:[NSColor secondaryLabelColor]];
        [tagLabel setFrame:NSMakeRect(370, H-170, 200, 16)];
        [content addSubview:tagLabel];

        g_tags = [[NSTextField alloc] initWithFrame:NSMakeRect(370, H-204, W-410, 28)];
        [g_tags setFont:[NSFont systemFontOfSize:13 weight:NSFontWeightRegular]];
        [g_tags setPlaceholderString:@"life, coding"];
        [content addSubview:g_tags];

        NSTextField *bLabel = [NSTextField labelWithString:@"Body"];
        [bLabel setFont:[NSFont systemFontOfSize:12 weight:NSFontWeightSemibold]];
        [bLabel setTextColor:[NSColor secondaryLabelColor]];
        [bLabel setFrame:NSMakeRect(370, H-238, 100, 16)];
        [content addSubview:bLabel];

        NSScrollView *bodyScroll = [[NSScrollView alloc] initWithFrame:NSMakeRect(370, 80, W-410, H-324)];
        [bodyScroll setBorderType:NSBezelBorder];
        [bodyScroll setHasVerticalScroller:YES];
        g_text = [[NSTextView alloc] initWithFrame:NSMakeRect(0,0,W-430,H-340)];
        [g_text setFont:[NSFont monospacedSystemFontOfSize:14 weight:NSFontWeightRegular]];
        [g_text setRichText:NO];
        [g_text setDelegate:g_delegate];
        [g_text setMinSize:NSMakeSize(0, H-340)];
        [g_text setMaxSize:NSMakeSize(FLT_MAX, FLT_MAX)];
        [g_text setVerticallyResizable:YES];
        [g_text setHorizontallyResizable:NO];
        [[g_text textContainer] setContainerSize:NSMakeSize(W-450, FLT_MAX)];
        [[g_text textContainer] setWidthTracksTextView:YES];
        [bodyScroll setDocumentView:g_text];
        [content addSubview:bodyScroll];

        NSTextField *hint = [NSTextField labelWithString:@"Rattle GUI (rattle-mac + rattle-mpe) — native macOS window. Entries loaded from Rattle app."];
        [hint setFont:[NSFont systemFontOfSize:11 weight:NSFontWeightRegular]];
        [hint setTextColor:[NSColor tertiaryLabelColor]];
        [hint setFrame:NSMakeRect(370, 48, W-420, 16)];
        [content addSubview:hint];

        [g_table reloadData];
        if (g_entries.count > 0) {
            [g_table selectRowIndexes:[NSIndexSet indexSetWithIndex:0] byExtendingSelection:NO];
            NSDictionary *e = g_entries[0];
            [g_title setStringValue:e[@"title"] ?: @""];
            [g_tags setStringValue:e[@"tags"] ?: @""];
            [g_text setString:e[@"body"] ?: @""];
            [g_status setStringValue:@"Ready"];
        }

        [win makeKeyAndOrderFront:nil];
        [NSApp activateIgnoringOtherApps:YES];
        [NSApp run];
    }
}
