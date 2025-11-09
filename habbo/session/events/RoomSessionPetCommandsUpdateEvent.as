package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetCommandsUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_COMMANDS:String = "RSPIUE_ENABLED_PET_COMMANDS";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_9822:Array;
      
      private var _SafeStr_9939:Array;
      
      public function RoomSessionPetCommandsUpdateEvent(param1:IRoomSession, param2:int, param3:Array, param4:Array, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSPIUE_ENABLED_PET_COMMANDS",param1,param5,param6);
         _SafeStr_2601 = param2;
         _SafeStr_9822 = param3;
         _SafeStr_9939 = param4;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get allCommands() : Array
      {
         return _SafeStr_9822;
      }
      
      public function get enabledCommands() : Array
      {
         return _SafeStr_9939;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_9822 = "_-V0"
 * @identifier _SafeStr_9939 = "_-W11"
 */
