package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetUpdateRoomPreviewEvent extends Event
   {
      
      private var _SafeStr_2510:String = "default";
      
      private var _SafeStr_2755:String = "default";
      
      private var _SafeStr_2507:String = "1.1";
      
      private var _SafeStr_9571:int = 64;
      
      public function CatalogWidgetUpdateRoomPreviewEvent(param1:String, param2:String, param3:String, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super("UPDATE_ROOM_PREVIEW",param5,param6);
         _SafeStr_2755 = param1;
         _SafeStr_2510 = param2;
         _SafeStr_2507 = param3;
         _SafeStr_9571 = param4;
      }
      
      public function get wallType() : String
      {
         return _SafeStr_2510;
      }
      
      public function get floorType() : String
      {
         return _SafeStr_2755;
      }
      
      public function get landscapeType() : String
      {
         return _SafeStr_2507;
      }
      
      public function get tileSize() : int
      {
         return _SafeStr_9571;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2507 = "_-vf"
 * @identifier _SafeStr_2510 = "_-G1J"
 * @identifier _SafeStr_2755 = "_-Z1f"
 * @identifier _SafeStr_9571 = "_-9c"
 */
