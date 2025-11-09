package com.sulake.habbo.ui.widget.messages
{
   import com.sulake.habbo.ui.widget.enums.AvatarExpressionEnum;
   
   public class RoomWidgetAvatarExpressionMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10856:String = "RWCM_MESSAGE_AVATAR_EXPRESSION";
      
      private var _SafeStr_8191:AvatarExpressionEnum;
      
      public function RoomWidgetAvatarExpressionMessage(param1:AvatarExpressionEnum)
      {
         super("RWCM_MESSAGE_AVATAR_EXPRESSION");
         _SafeStr_8191 = param1;
      }
      
      public function get animation() : AvatarExpressionEnum
      {
         return _SafeStr_8191;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8191 = "_-S1F"
 * @identifier _SafeStr_10856 = "_-j1i"
 */
