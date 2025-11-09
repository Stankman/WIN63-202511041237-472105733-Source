package com.sulake.habbo.roomevents.events
{
   import flash.events.Event;
   
   public class WiredUserClickHandledEvent extends Event
   {
      
      public static const WIRED_USER_CLICK_HANDLED:String = "WIRED_USER_CLICK_HANDLED";
      
      private var _index:int;
      
      private var _SafeStr_2683:Boolean;
      
      public function WiredUserClickHandledEvent(param1:String, param2:int, param3:Boolean, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _index = param2;
         _SafeStr_2683 = param3;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get openMenu() : Boolean
      {
         return _SafeStr_2683;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2683 = "_-Kg"
 */
