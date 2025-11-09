package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetLevelUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_LEVEL_UPDATE:String = "RWPLUE_PET_LEVEL_UPDATE";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_2467:int;
      
      public function RoomWidgetPetLevelUpdateEvent(param1:int, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super("RWPLUE_PET_LEVEL_UPDATE",param3,param4);
         _SafeStr_2601 = param1;
         _SafeStr_2467 = param2;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get level() : int
      {
         return _SafeStr_2467;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2601 = "_-Zd"
 */
