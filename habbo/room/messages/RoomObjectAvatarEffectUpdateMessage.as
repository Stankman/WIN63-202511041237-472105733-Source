package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarEffectUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_6683:int;
      
      private var _SafeStr_3437:int;
      
      public function RoomObjectAvatarEffectUpdateMessage(param1:int = 0, param2:int = 0)
      {
         super();
         _SafeStr_6683 = param1;
         _SafeStr_3437 = param2;
      }
      
      public function get effect() : int
      {
         return _SafeStr_6683;
      }
      
      public function get delayMilliSeconds() : int
      {
         return _SafeStr_3437;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3437 = "_-720"
 * @identifier _SafeStr_6683 = "_-126"
 */
