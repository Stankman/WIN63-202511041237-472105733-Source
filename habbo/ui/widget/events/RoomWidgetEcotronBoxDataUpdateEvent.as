package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetEcotronBoxDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_PACKAGEINFO:String = "RWEBDUE_PACKAGEINFO";
      
      public static const _SafeStr_10175:String = "RWEBDUE_CONTENTS";
      
      private var _SafeStr_2599:int = -1;
      
      private var _text:String;
      
      private var _furniTypeName:String;
      
      private var _SafeStr_2452:Boolean;
      
      private var _SafeStr_9495:BitmapData;
      
      public function RoomWidgetEcotronBoxDataUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:BitmapData = null, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_2599 = param2;
         _text = param3;
         _furniTypeName = param4;
         _SafeStr_2452 = param5;
         _SafeStr_9495 = param6;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get controller() : Boolean
      {
         return _SafeStr_2452;
      }
      
      public function get iconBitmapData() : BitmapData
      {
         return _SafeStr_9495;
      }
      
      public function get furniTypeName() : String
      {
         return _furniTypeName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_9495 = "_-XM"
 * @identifier _SafeStr_10175 = "_-K1v"
 */
