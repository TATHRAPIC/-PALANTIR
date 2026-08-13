-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

--  Mozilla.IOPR -- Input/Output Protocol Relay
--
--  Provides a protocol-agnostic relay interface for reading and writing
--  byte-oriented data streams.

with Ada.Streams;

package Mozilla.IOPR is

   --  Maximum size of a single transfer unit
   Max_Buffer_Size : constant := 65_536;

   --  Size of each chunk used by Relay_Data when transferring data.
   Default_Chunk_Size : constant := 4096;

   --  A Relay is an abstract I/O endpoint that can send and receive data.
   type Relay is abstract tagged limited private;
   type Relay_Access is access all Relay'Class;

   --  Read up to Buffer'Length bytes into Buffer; Last is the index of the
   --  last element actually read.  Last < Buffer'First indicates end-of-data.
   procedure Read
     (Self   : in out Relay;
      Buffer : out    Ada.Streams.Stream_Element_Array;
      Last   : out    Ada.Streams.Stream_Element_Offset) is abstract;

   --  Write all bytes in Buffer to the relay.
   procedure Write
     (Self   : in out Relay;
      Buffer : in     Ada.Streams.Stream_Element_Array) is abstract;

   --  Close the relay and release any associated resources.
   procedure Close (Self : in out Relay) is abstract;

   --  Returns True when the relay has no more data to read.
   function End_Of_Data (Self : Relay) return Boolean is abstract;

   --  Transfer all available data from Source to Destination.
   --  Read signals end-of-data by returning Last < Buffer'First (i.e. Last = 0
   --  when the buffer is indexed from 1).  Implementations must honour this
   --  convention; End_Of_Data is a non-blocking readiness query for callers.
   procedure Relay_Data
     (Source      : in out Relay'Class;
      Destination : in out Relay'Class);

private

   type Relay is abstract tagged limited null record;

end Mozilla.IOPR;
