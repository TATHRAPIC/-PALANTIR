# -PALANTIR — Mozilla.IOPR

An Ada library providing `Mozilla.IOPR`, a protocol-agnostic
Input/Output Protocol Relay interface for byte-oriented data streams.

Licensed under the [Mozilla Public License 2.0](LICENSE).

## Overview

`Mozilla.IOPR` exposes an abstract `Relay` type with `Read`, `Write`,
`Close`, and `End_Of_Data` primitives.  Concrete relay implementations
(e.g. file, socket, pipe) derive from this type.  The library also
provides the convenience procedure `Relay_Data`, which copies all
available data from one relay endpoint to another in 4 KiB chunks.

## Building

Requires GNAT (Ada 2012).

```sh
gprbuild -P mozilla_iopr.gpr
```

## Usage

```ada
with Mozilla.IOPR; use Mozilla.IOPR;

-- 1. Derive a concrete relay from Mozilla.IOPR.Relay and implement
--    the four abstract primitives.
--
-- 2. Transfer data between two relays:
--
--    Relay_Data (Source => My_Input, Destination => My_Output);
```                       
