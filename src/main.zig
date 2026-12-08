const std = @import("std");
const dwrite = @import("dwrite.zig");
const DelayedWriteStruct = dwrite.DelayedWriteStruct;
const qbank = @import("qbank.zig");
const Question = qbank.Question;
const Level = @import("level.zig");

// todo: not impl;
//
// 2.03; Scrypt in Catalogue points to wrong location, correct it by going to the GitHub repository and getting the right URL.
// 2.04; Program distributed as a ZIP, but do not have a ZIP actor. Point to a Catalogue that has a ZIP extraction install actor.
// 2.05; Program installs properly, but cannot be invoked from the terminal by its name. Must add own link role to the Scrypt so that it can run.
// 2.06; Two Catalogues provide Scrypts with the same name. Requires user to investigate and configure so that the proper one is prioritized.
// 2.07; Text document Scrypt, contains the flag
//
// 3.01; provide a remote url and name of program, no Catalogue given to user defines it. Create a Scrypt definition in your own Catalogue that allows you to install it with ScryptKyddy.
// 3.02; 

pub fn correct(dw: DelayedWriteStruct, points: *usize, amount: usize) !void {
    const previous = points.*;
    points.* += amount;
    var buffer: [1024]u8 = undefined;
    dw.write(try std.fmt.bufPrint(&buffer, "Correct! You have earned {} points :)\n", .{points.*}));

    try Level.checkRewards(previous, points.*, dw);
}

pub fn main(init: std.process.Init) !void {
    const argv = try init.minimal.args.toSlice(init.arena.allocator());
    var ms_delay: i64 = 45;
    if (argv.len > 1) {
        ms_delay = try std.fmt.parseInt(i64, argv[1], 10);
    }

    var points: usize = 0;

    const dw = DelayedWriteStruct {
        .io = init.io,
        .ms = ms_delay,
        .punctuations = &.{
            .{ .char = ',', .x = 4 },
            .{ .char = ';', .x = 4 },
            .{ .char = '.', .x = 8 },
            .{ .char = '?', .x = 8 },
            .{ .char = '!', .x = 8 },
        },
    };

    const chapters = .{
        ch01,
        ch02,
    };

    var buffer: [1024]u8 = undefined;

    while (true) {
        dw.write("\n=== ScryptKyddy ===\n\n");

        inline for (chapters, 1..) |_, i| {
            dw.write(std.fmt.comptimePrint("  {d}. Chapter {d:0>2}\n", .{ i, i }));
        }

        dw.write("\n  0. Exit Tutorial\n\n");
        dw.write("Select a chapter: ");

        var stdin_buffer: [1024]u8 = undefined;
        var stdin = std.Io.File.stdin().reader(init.io, &stdin_buffer);

        const line = try stdin.interface.takeDelimiter('\n') orelse break;
        const selection = std.mem.trim(u8, line, " \r\t");

        const chapter = std.fmt.parseInt(usize, selection, 10) catch { dw.write("Invalid selection.\n"); continue; };

        if (chapter == 0) break;
        if (chapter > chapters.len) { dw.write("Chapter unavailable.\n"); continue; }
        inline for (chapters, 1..) |run, i| { if (chapter == i) { try run(&points, dw, init); }}
        dw.write(try std.fmt.bufPrint(&buffer, "\nChapter {d:0>2} done. You have {d} points!\n", .{ chapter, points }));
    }

    dw.write(try std.fmt.bufPrint(&buffer, "\nTutorial exited. Total points: {d}\n", .{points},
    ));
}

pub fn ch02(points: *usize, dw: DelayedWriteStruct, init: std.process.Init) !void {
    dw.write(
        \\Welcome to chapter 2 of the ScryptKyddy Interactive Tutorial! :)
        \\
        \\ScryptKyddy is available in its GitHub repository, built for a few platforms. You can download the standalone executable for your system here:
        \\https://github.com/carrierpigeondev/scryptkyddy/releases
        \\
        \\Because ScryptKyddy is solely a command-line program, you will need to open a terminal in the directory where the executable you downloaded is located.
        \\
        \\(Note, replaced <sk> with the name of the executable you downloaded in the commands that follow.)
        \\
        \\ScryptKyddy is built so that its usage syntax is very simple. To install an available Scrypt, simply run "<sk> (Scrypt Name)".
        \\For instance, "<sk> penguin" to install the penguin Scrypt if and only if it is available.
        \\
        \\However, some Scrypts require suffixes in order to let ScryptKyddy know what kind of Scrypt it is. This is applicable to Actors and to Catalogues.
        \\Actors require the @Actor suffix and Catalogues require the @Catalogue suffix (it is case sensitive).
        \\
        \\ScryptKyddy automatically refreshes what Scrypts are available to it based on installed Catalogues each time the program is run.
        \\
        \\ScryptKyddy, however, also has special usages called Directives, using the syntax "<sk> !(Directive)". Note the leading ! before the beginning of the Directive.
        \\
        \\The most important one for you right now is the !bootstrap Directive, run with "<sk> !bootstrap". These are case sensitive (must be lowercase).
        \\
        \\The !bootstrap Directive will direct you on setting up your environment and will also setup the default Catalogue for you.
        \\
        \\This part of the interactive tutorial will require you to report flags from program output, setting up ScryptKyddy in such ways to access the programs.
        \\Your flags will be in the format similar to sk{c8e1b57f80b99ef92d4271cef550847d} where 'sk' prefixes a random MD5 hash betwixt curly
        \\Answer each question with the full flag, including the prefix and braces.
        \\
        \\Note: On Windows, append a .exe to each the program Scrypt names (i.e., "penguin" becomes "penguin.exe")
        \\Note: On Windows, AFTER YOU RUN !bootstrap, you MUST install the Actor "windows-shortcut-actor.exe" from "extra-actors" Catalogue (remember the suffix).
        \\Otherwise, you will receive an ActorNotDefined error at Install even if you get a success message (most likely indicating that the Fetch worked).
    );

    dw.write("Press enter to continue...");
    try dwrite.wait_on_user(init.io);

    if (try (Question {
        .prompt = "01: Provided by the default Catalogue, itself provided after !bootstrap, is a remote Catalogue with the source URL (https://raw.githubusercontent.com/carrierpigeondev/sk-outpost/refs/heads/master/external/outpost-catalogue.toml). This Catalogue provides a program called 'penguin'.\nInstall this program and run it to receive the flag.\n\n(Hint: you need to install ScryptKyddy, run the !boostrap Directive, setup your environment, analyze the default Catalogue to find the name of the Catalogue containing 'penguin' by the given source URL, install that with ScryptKyddy and the proper prefix, then install penguin and run it.\n> ",
        .answers = &.{"sk{2b9aafdb63ea2ae0970630e62e445677}"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 100);

    // if (try (Question {
    //     .prompt = "02: Now that you've added the Outpost Catalogue, you also have a program available called 'bakdoor'. Installing this program may result in an error due to a misconfiguration in Integrity role of the Catalogue itself. Correct your local version of the Catalogue so that the program installs.\nInstall this program and run it to receive the flag.\n>  ",
    //     .answers = &.{"sk{8a608b584168c1b3bce359856b6f0f17}"},
    //     .dw = dw,
    // }).until_correct(init.io)) try correct(dw, points, 10);
}

pub fn ch01(points: *usize, dw: DelayedWriteStruct, init: std.process.Init) !void {
    dw.write(
        \\Welcome to the ScryptKyddy Interactive Tutorial!
        \\
        \\Through this *experience* you will learn how to use ScryptKyddy, setup your own environment to download programs, and fix configuration to test your understanding.
        \\
        \\By answering questions and solving puzzles (through making changes to your system) you will receive points.
        \\and points are cool :D ...
        \\
        \\anyhow, before you begin to make changes to this system, it would probably be a good idea to understand what ScryptKyddy actually is.
        \\
        \\ScryptKyddy is an unconventional package manager that delegates package-management operations to interchangeable bits of code called Actors.
        \\
        \\It is vitally important to understand that ScryptKyddy doesn't install 'packages' in the traditional sense, but instead Scrypts, which are not always executable programs.
        \\
        \\To define some terms:
        \\- A Catalogue is a collection of Scrypt definitions.
        \\- An Actor is an executable bit of code (an external file, or functions built into ScryptKyddy itself) to perform Roles.
        \\- A Role is an operation that an Actor implements (will be elaborated upon).
        \\
        \\Both Catalogues and Actors are types of Scrypts, and are installed with ScryptKyddy itself.
        \\
        \\A Scrypt definition in a Catalogue defines its name, its source (a location from where the Scrypt is obtained), as well as the Roles which the Scrypt requires and the Actors that implement them.
        \\
        \\There are only two essential Roles that all Scrypts must require: Fetch and Install. The Fetch Role obtains the Scrypt contents from the defined source, and the Install Role writes or extracts the Scrypt contents to the system.
        \\
        \\Optionally, a Scrypt can require the Integrity Role, which verifies the Scrypt contents, such as with a checksum, or the Link Role, which, such as in the case of a program, give the Scrypt a symlink, shortcut, or executable permissions.
        \\
        \\
        ,
    );

    dw.write("Press enter to continue...");
    try dwrite.wait_on_user(init.io);

    dw.write("ok, before going into actually using ScryptKyddy, lets make sure you understand the basics\n\n");

    if (try (Question {
        .prompt = "01: What does ScryptKyddy install?\n> ",
        .answers = &.{"scrypts", "scrypt"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 10);

    if (try (Question {
        .prompt = "02: What is responsible for performing an operation in ScryptKyddy?\n> ",
        .answers = &.{"actors", "actor"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 10);

    if (try (Question {
        .prompt = "03: What is an operation performed by an Actor called?\n> ",
        .answers = &.{"roles", "role"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 10);

    if (try (Question {
        .prompt = "04: True or false: All Scrypts are executable programs\n> ",
        .answers = &.{"false"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 10);

    if (try (Question {
        .prompt = "05: Suppose a Scrypt definition in a Catalogue only requires the Fetch Role, but no others are defined.\nWhich essential Role is missing?\n> ",
        .answers = &.{"install"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 10);

    if (try (Question {
        .prompt = "06: A Scrypt's contents are successfully fetched, but they do not match the checksum defined in the Catalogue.\nWhich Role is intended to detect this problem?\n> ",
        .answers = &.{"integrity"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 25);
    dw.write("Fun fact: The Integrity Role will also halt ScryptKyddy when an Integrity Role reports failure to protect your system.\n");

    if (try (Question {
        .prompt = "07: You wish to install a plain text document from a remote server at the LAN server path `http://192.168.1.10/remote-document.txt`. You decide you do not need to verify its contents or make it executable, but do need to make a shortcut to it.\nWhich Role is not necessary for the Scrypt in the Catalogue to require?\n> ",
        .answers = &.{"integrity"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 25);
    dw.write("Note: As such, you would need Fetch, Install, and Link Roles.\n");

    if (try (Question {
        .prompt = "08: The developer of esteemed image editing program `GraphicDesignIsMyPassion` was originally distributed as a Scrypt containing an uncompressed executable. However, the developer decided to change distribution to move the executable inside a ZIP archive.\nIf the Scrypt is obtainable by the same methods as before the change, which Role needs an Actor capable of handling the new file format?\n> ",
        .answers = &.{"install"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 25);

    dw.write("09: You wish to distribute a program called `penguin`. It is distributed as a .tar.gz archive on a remote FTP server. You also want to verify that the archive matches a known checksum, extract its contents, and create a symlink to an executable file.\n(Multi-part question)\n");
    if (try (Question {
        .prompt = "A) What is the Scrypt name?\n> ",
        .answers = &.{"penguin"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 5);

    if (try (Question {
        .prompt = "B) Which Role verifies the checksum?\n> ",
        .answers = &.{"integrity"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 5);

    if (try (Question {
        .prompt = "C) Which Role obtains the .tar.gz file from the FTP server?\n> ",
        .answers = &.{"fetch"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 5);

    if (try (Question {
        .prompt = "D) Which Role creates the symlink?\n> ",
        .answers = &.{"link"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 5);

    if (try (Question {
        .prompt = "E) Which Role extracts the contents?\n> ",
        .answers = &.{"install"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 5);

    if (try (Question {
        .prompt = "F) Say you only have a ZIP extracting Actor. The same FTP server provides a .tar.gz extracting Actor which properly implements the suitable Role as expected. However, you also do not have an Actor that can retrieve contents from an FTP server.\nConstruct a sequence of steps (letters in sequence, e.g., abc; you will not use all of them) you would need to take so that you could install `penguin`, beginning with the current configuration.\na: Install the .tar.gz Install Actor using ScryptKyddy\nb: Install `penguin` using ScryptKyddy\nc: Install another ZIP-extracting Actor using ScryptKyddy\nd: Obtain an FTP Fetch Actor through an available Catalogue\ne: Modify ScryptKyddy source code to support FTP\n> ",
        .answers = &.{"dab"},
        .dw = dw,
    }).until_correct(init.io)) try correct(dw, points, 50);
}
