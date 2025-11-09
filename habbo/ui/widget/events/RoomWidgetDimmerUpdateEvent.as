package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetDimmerUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10625:String = "RWDUE_PRESETS";
      
      public static const DIMMER_HIDE:String = "RWDUE_HIDE";
      
      private var _SafeStr_3436:int = 0;
      
      private var _SafeStr_2325:Array = [];
      
      private var _SafeStr_2515:int = 0;
      
      private var _SafeStr_3728:Boolean = false;
      
      public function RoomWidgetDimmerUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function get selectedPresetId() : int
      {
         return _SafeStr_3436;
      }
      
      public function get presetCount() : int
      {
         return _SafeStr_2325.length;
      }
      
      public function get presets() : Array
      {
         return _SafeStr_2325;
      }
      
      public function set selectedPresetId(param1:int) : void
      {
         _SafeStr_3436 = param1;
      }
      
      public function get itemId() : int
      {
         return _SafeStr_2515;
      }
      
      public function set itemId(param1:int) : void
      {
         _SafeStr_2515 = param1;
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_3728;
      }
      
      public function set isOn(param1:Boolean) : void
      {
         _SafeStr_3728 = param1;
      }
      
      public function storePreset(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:RoomWidgetDimmerUpdateEventPresetItem = new RoomWidgetDimmerUpdateEventPresetItem(param1,param2,param3,param4);
         _SafeStr_2325[param1 - 1] = _loc5_;
      }
      
      public function getPreset(param1:int) : RoomWidgetDimmerUpdateEventPresetItem
      {
         if(param1 < 0 || param1 >= _SafeStr_2325.count)
         {
            return null;
         }
         return _SafeStr_2325[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2325 = "_-Y1y"
 * @identifier _SafeStr_2515 = "_-JT"
 * @identifier _SafeStr_3436 = "_-c13"
 * @identifier _SafeStr_3728 = "_-v1s"
 * @identifier _SafeStr_10625 = "_-z1p"
 */
