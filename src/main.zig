const std = @import("std");

// text:
// Welcome to the ScryptKyddy Interactive Tutorial!
// Through this *experience* you will learn how to use ScryptKyddy, setup your own environment to download programs,
// and fix configuration to test your understanding.
// By answering questions and solving puzzles (through making changes to your system) you will receive points.
// 
// and points are cool.
// or something.
//
// anyhow, before you begin to make changes to this system, it would probably be a good idea to understand what
// ScryptKyddy actually is.
//
//
// ScryptKyddy is an unconventional package manager that delegates package-management operations to interchangeable
// bits of code called Actors.
//
// It is vitally important to understand that ScryptKyddy doesn't install 'packages' in the traditional sense, but
// instead Scrypts, which are not always executable programs.
// 
// To define some terms:
// A Catalogue is a collection of Scrypt definitions.
// An Actor is an executable bit of code (an external file, or functions built into ScryptKyddy itself) to perform:
// Roles. A Role is an operation that an Actor implements (will be elaborated upon).
//
// Both Catalogues and Actors are types of Scrypts, and are installed with ScryptKyddy itself.
//
// A Scrypt definition in a Catalogue defines its name, its source (a location from where the Scrypt is obtained), as
// well as the Roles which the Scrypt requires and the Actors that implement them.
//
// There are only two essential Roles that all Scrypts must require: Fetch and Install. The Fetch Role obtains the
// Scrypt contents from the defined source, and the Install Role writes or extracts the Scrypt contents to the system.
//
// Optionally, a Scrypt can require the Integrity Role, which verifies the Scrypt contents, such as with a checksum, or
// the Link Role, which, such as in the case of a program, give the Scrypt a symlink, shortcut, or executable permissions.
//
//
//
// ok, first some basic reading comphrension to make sure you understand the basics:
//
// 01: What does ScryptKyddy install?
// Scrypts
//
// 02: What is responsible for performing an operation in ScryptKyddy?
// Actor
//
// 03: What is an operation performed by an Actor called?
// Role
//
// 04: True or false: All Scrypts are executable programs
// False
//
// 05: Suppose a Scrypt definition in a Catalogue only requires the Fetch Role, but no others are defined.
//     Which essential Role is missing?
// Install
//
// 06: A Scrypt's contents are successfully fetched, but they do not match the checksum defined in the Catalogue.
//     Which Role is intended to detect this problem?
// Integrity
// Note: Did you know that the Integrity Role will also halt ScryptKyddy when an Integrity Role reports failure to protect
//       your system?
//
// 07: You wish to install a plain text document from a remote server at the LAN server path `192.168.1.10/document.txt`.
//     You do not need to verify its contents or make it executable, but do need to make a shortcut to it.
//     What are the minimum necessary Roles for the Scrypt to require?
// Fetch Install Link
//
// 08: The developer of esteemed image editing program `GraphicDesignIsMyPassion` was originally distributed as a Scrypt
//     containing an uncompressed executable. However, the developer decided to change distribution to move the executable
//     inside a ZIP archive. If the Scrypt is obtainable by the same methods, which Role needs an Actor capable of handling
//     the new file format?
// Install

pub fn main(init: std.process.Init) !void {

}
