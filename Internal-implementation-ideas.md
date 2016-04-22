Ideas related to our internal implementation, not necessarily user-facing.

* Rather than issuing a message before a run-time indexing violation in C++, which may be followed by a crash if there is indeed an error, we may be ready to bail out cleanly instead.  The reason it was initially implemented simply as a message rather than a controlled bail-out was that we weren't sure if the error-trapping itself could be buggy.  For a long time now it has appeared to be correct, so it would make sense to grab control if we detect a run-time indexing violation.

* Even in cases where size processing doesn't recurse, we could at least check if names used in arguments are known to exist.  Otherwise they just create a C++ compiled error.

* In a similar vein, we could provide informative errors when something is just named wrong or doesn't exist.