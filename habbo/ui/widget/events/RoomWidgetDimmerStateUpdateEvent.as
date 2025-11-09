package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetDimmerStateUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10128:String = "RWDSUE_DIMMER_STATE";
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_9421:int;
      
      private var _SafeStr_2762:int;
      
      private var _color:uint;
      
      private var _SafeStr_8616:int;
      
      private var _SafeStr_2599:int;
      
      public function RoomWidgetDimmerStateUpdateEvent(param1:int, param2:int, param3:int, param4:int, param5:uint, param6:uint, param7:Boolean = false, param8:Boolean = false)
      {
         super("RWDSUE_DIMMER_STATE",param7,param8);
         _SafeStr_2599 = param1;
         _SafeStr_2288 = param2;
         _SafeStr_9421 = param3;
         _SafeStr_2762 = param4;
         _color = param5;
         _SafeStr_8616 = param6;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get presetId() : int
      {
         return _SafeStr_9421;
      }
      
      public function get effectId() : int
      {
         return _SafeStr_2762;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : uint
      {
         return _SafeStr_8616;
      }
      
      public function get objectId() : uint
      {
         return _SafeStr_2599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2762 = "_-71E"
 * @identifier _SafeStr_8616 = "_-1W"
 * @identifier _SafeStr_9421 = "_-zh"
 * @identifier _SafeStr_10128 = "_-LX"
 */
