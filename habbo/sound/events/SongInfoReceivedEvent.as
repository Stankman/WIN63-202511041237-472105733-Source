package com.sulake.habbo.sound.events
{
   import flash.events.Event;
   
   public class SongInfoReceivedEvent extends Event
   {
      
      public static const TRAX_SONG_INFO_RECEIVED:String = "SIR_TRAX_SONG_INFO_RECEIVED";
      
      private var _SafeStr_2485:int;
      
      public function SongInfoReceivedEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_2485 = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 */
