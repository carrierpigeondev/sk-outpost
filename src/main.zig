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

pub fn main(init: std.process.Init) !void {

}
