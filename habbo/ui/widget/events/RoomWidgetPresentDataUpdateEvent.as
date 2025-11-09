package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPresentDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_PACKAGEINFO:String = "RWPDUE_PACKAGEINFO";
      
      public static const _SafeStr_10175:String = "RWPDUE_CONTENTS";
      
      public static const _SafeStr_10281:String = "RWPDUE_CONTENTS_CLUB";
      
      public static const _SafeStr_10939:String = "RWPDUE_CONTENTS_FLOOR";
      
      public static const UPDATE_CONTENTS_LANDSCAPE:String = "RWPDUE_CONTENTS_LANDSCAPE";
      
      public static const UPDATE_CONTENTS_WALLPAPER:String = "RWPDUE_CONTENTS_WALLPAPER";
      
      public static const UPDATE_CONTENTS_IMAGE:String = "RWPDUE_CONTENTS_IMAGE";
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_2592:int = 0;
      
      private var _SafeStr_2250:String = "";
      
      private var _text:String;
      
      private var _SafeStr_2452:Boolean;
      
      private var _SafeStr_9495:BitmapData;
      
      private var _purchaserName:String;
      
      private var _SafeStr_9984:String;
      
      private var _SafeStr_3611:int = -1;
      
      private var _SafeStr_3707:String = "";
      
      private var _placedInRoom:Boolean;
      
      private var _SafeStr_3166:Boolean;
      
      public function RoomWidgetPresentDataUpdateEvent(param1:String, param2:int, param3:String, param4:Boolean = false, param5:BitmapData = null, param6:String = null, param7:String = null, param8:Boolean = false, param9:Boolean = false, param10:* = false)
      {
         super(param1,param8,param9);
         _SafeStr_2599 = param2;
         _text = param3;
         _SafeStr_2452 = param4;
         _SafeStr_9495 = param5;
         _purchaserName = param6;
         _SafeStr_9984 = param7;
         _SafeStr_3166 = param10;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_2592 = param1;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_2250;
      }
      
      public function set itemType(param1:String) : void
      {
         _SafeStr_2250 = param1;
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
      
      public function get purchaserName() : String
      {
         return _purchaserName;
      }
      
      public function get purchaserFigure() : String
      {
         return _SafeStr_9984;
      }
      
      public function get placedItemId() : int
      {
         return _SafeStr_3611;
      }
      
      public function set placedItemId(param1:int) : void
      {
         _SafeStr_3611 = param1;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function set placedInRoom(param1:Boolean) : void
      {
         _placedInRoom = param1;
      }
      
      public function get placedItemType() : String
      {
         return _SafeStr_3707;
      }
      
      public function set placedItemType(param1:String) : void
      {
         _SafeStr_3707 = param1;
      }
      
      public function get trustedSender() : Boolean
      {
         return _SafeStr_3166;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3166 = "_-A10"
 * @identifier _SafeStr_3611 = "_-F2l"
 * @identifier _SafeStr_3707 = "_-B1e"
 * @identifier _SafeStr_9495 = "_-XM"
 * @identifier _SafeStr_9984 = "_-cs"
 * @identifier _SafeStr_10175 = "_-K1v"
 * @identifier _SafeStr_10281 = "_-8z"
 * @identifier _SafeStr_10939 = "_-cE"
 */
