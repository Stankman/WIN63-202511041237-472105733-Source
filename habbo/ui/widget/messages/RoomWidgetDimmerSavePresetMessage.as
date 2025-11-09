package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDimmerSavePresetMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_SAVE_DIMMER_PRESET:String = "RWSDPM_SAVE_PRESET";
      
      private var _presetNumber:int;
      
      private var _SafeStr_3150:int;
      
      private var _color:uint;
      
      private var _SafeStr_8616:int;
      
      private var _SafeStr_9718:Boolean;
      
      private var _SafeStr_2599:int;
      
      public function RoomWidgetDimmerSavePresetMessage(param1:int, param2:int, param3:uint, param4:int, param5:Boolean, param6:int)
      {
         super("RWSDPM_SAVE_PRESET");
         _presetNumber = param1;
         _SafeStr_3150 = param2;
         _color = param3;
         _SafeStr_8616 = param4;
         _SafeStr_9718 = param5;
         _SafeStr_2599 = param6;
      }
      
      public function get presetNumber() : int
      {
         return _presetNumber;
      }
      
      public function get effectTypeId() : int
      {
         return _SafeStr_3150;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : int
      {
         return _SafeStr_8616;
      }
      
      public function get apply() : Boolean
      {
         return _SafeStr_9718;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3150 = "_-Z16"
 * @identifier _SafeStr_8616 = "_-1W"
 * @identifier _SafeStr_9718 = "_-h1M"
 */
