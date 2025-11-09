package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   
   public class HabboInventoryEffectsEvent extends Event
   {
      
      public static const _SafeStr_10442:String = "HIEE_EFFECTS_CHANGED";
      
      private var _SafeStr_2412:Array;
      
      public function HabboInventoryEffectsEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2412 = "_-Cc"
 * @identifier _SafeStr_10442 = "_-92Z"
 */
