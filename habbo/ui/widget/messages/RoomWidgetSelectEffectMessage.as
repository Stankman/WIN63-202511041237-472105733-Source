package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetSelectEffectMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10706:String = "RWCM_MESSAGE_SELECT_EFFECT";
      
      public static const _SafeStr_10711:String = "RWCM_MESSAGE_UNSELECT_EFFECT";
      
      public static const _SafeStr_11021:String = "RWCM_MESSAGE_UNSELECT_ALL_EFFECTS";
      
      private var _SafeStr_7414:int;
      
      public function RoomWidgetSelectEffectMessage(param1:String, param2:int = -1)
      {
         super(param1);
         _SafeStr_7414 = param2;
      }
      
      public function get effectType() : int
      {
         return _SafeStr_7414;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7414 = "_-72L"
 * @identifier _SafeStr_10706 = "_-B2p"
 * @identifier _SafeStr_10711 = "_-31Q"
 * @identifier _SafeStr_11021 = "_-I2J"
 */
