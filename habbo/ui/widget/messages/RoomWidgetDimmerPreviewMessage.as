package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDimmerPreviewMessage extends RoomWidgetMessage
   {
      
      public static const PREVIEW:String = "RWDPM_PREVIEW_DIMMER_PRESET";
      
      private var _color:uint;
      
      private var _SafeStr_8616:int;
      
      private var _SafeStr_9680:Boolean;
      
      public function RoomWidgetDimmerPreviewMessage(param1:uint, param2:int, param3:Boolean)
      {
         super("RWDPM_PREVIEW_DIMMER_PRESET");
         _color = param1;
         _SafeStr_8616 = param2;
         _SafeStr_9680 = param3;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : int
      {
         return _SafeStr_8616;
      }
      
      public function get bgOnly() : Boolean
      {
         return _SafeStr_9680;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8616 = "_-1W"
 * @identifier _SafeStr_9680 = "_-B1A"
 */
