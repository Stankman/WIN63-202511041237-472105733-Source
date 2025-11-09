package com.sulake.room.events
{
   import flash.events.Event;
   
   public class RoomContentLoadedEvent extends Event
   {
      
      public static const CONTENT_LOAD_SUCCESS:String = "RCLE_SUCCESS";
      
      public static const CONTENT_LOAD_FAILURE:String = "RCLE_FAILURE";
      
      public static const CONTENT_LOAD_CANCEL:String = "RCLE_CANCEL";
      
      private var _SafeStr_2707:String;
      
      public function RoomContentLoadedEvent(param1:String, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_2707 = param2;
      }
      
      public function get contentType() : String
      {
         return _SafeStr_2707;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2707 = "_-U1K"
 */
