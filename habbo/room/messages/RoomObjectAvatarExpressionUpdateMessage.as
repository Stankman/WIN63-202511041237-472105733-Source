package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarExpressionUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_2546:int = -1;
      
      public function RoomObjectAvatarExpressionUpdateMessage(param1:int = -1)
      {
         super();
         _SafeStr_2546 = param1;
      }
      
      public function get expressionType() : int
      {
         return _SafeStr_2546;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2546 = "_-41Z"
 */
