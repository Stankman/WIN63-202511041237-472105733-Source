package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetUseProductMessage extends RoomWidgetMessage
   {
      
      public static const PET_PRODUCT:String = "RWUPM_PET_PRODUCT";
      
      public static const MONSTERPLANT_SEED:String = "RWUPM_MONSTERPLANT_SEED";
      
      private var _SafeStr_9667:int = 0;
      
      private var _SafeStr_2601:int = -1;
      
      public function RoomWidgetUseProductMessage(param1:String, param2:int, param3:int = -1)
      {
         super(param1);
         _SafeStr_9667 = param2;
         _SafeStr_2601 = param3;
      }
      
      public function get roomObjectId() : int
      {
         return _SafeStr_9667;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_9667 = "_-cx"
 */
