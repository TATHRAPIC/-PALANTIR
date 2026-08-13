-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

package body Mozilla.IOPR is

   procedure Relay_Data
     (Source      : in out Relay'Class;
      Destination : in out Relay'Class)
   is
      subtype Chunk_Range is Ada.Streams.Stream_Element_Offset
        range 1 .. Default_Chunk_Size;
      Chunk : Ada.Streams.Stream_Element_Array (Chunk_Range);
      Last  : Ada.Streams.Stream_Element_Offset;
   begin
      loop
         Source.Read (Chunk, Last);
         --  End-of-data sentinel: Last < Chunk'First (= 1), i.e. Last = 0.
         exit when Last < Chunk'First;
         Destination.Write (Chunk (Chunk'First .. Last));
      end loop;
   end Relay_Data;

end Mozilla.IOPR;
