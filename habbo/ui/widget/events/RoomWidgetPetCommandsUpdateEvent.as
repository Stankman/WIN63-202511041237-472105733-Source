package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetCommandsUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_COMMANDS:String = "RWPCUE_PET_COMMANDS";
      
      public static const OPEN_PET_TRAINING:String = "RWPCUE_OPEN_PET_TRAINING";
      
      public static const CLOSE_PET_TRAINING:String = "RWPCUE_CLOSE_PET_TRAINING";
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2427:Array;
      
      private var _SafeStr_2408:Array;
      
      public function RoomWidgetPetCommandsUpdateEvent(param1:int, param2:Array, param3:Array, param4:Boolean = false, param5:Boolean = false)
      {
         super("RWPCUE_PET_COMMANDS",param4,param5);
         _SafeStr_2485 = param1;
         _SafeStr_2427 = param2;
         _SafeStr_2408 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get allCommands() : Array
      {
         return _SafeStr_2427;
      }
      
      public function get enabledCommands() : Array
      {
         return _SafeStr_2408;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2408 = "_-h1W"
 * @identifier _SafeStr_2427 = "_-eQ"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
