package com.sulake.habbo.sound.events
{
   import flash.events.Event;
   
   public class TraxSongLoadEvent extends Event
   {
      
      public static const TRAX_LOAD_COMPLETE:String = "TSLE_TRAX_LOAD_COMPLETE";
      
      public static const TRAX_LOAD_FAILED:String = "TSLE_TRAX_LOAD_FAILED";
      
      private var _SafeStr_2485:int;
      
      public function TraxSongLoadEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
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
