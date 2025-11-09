package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events
{
   import flash.events.Event;
   
   public class PathResetEvent extends Event
   {
      
      public static const MOVING_OBJECT_PATH_RESET:String = "LWMOPRE_MOVING_OBJECT_PATH_RESET";
      
      private var _SafeStr_2599:int;
      
      public function PathResetEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         _SafeStr_2599 = param2;
         super("LWMOPRE_MOVING_OBJECT_PATH_RESET",param3,param4);
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 */
