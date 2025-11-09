package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetChooserContentEvent extends RoomWidgetUpdateEvent
   {
      
      public static const USER_CHOOSER_CONTENT:String = "RWCCE_USER_CHOOSER_CONTENT";
      
      public static const FURNI_CHOOSER_CONTENT:String = "RWCCE_FURNI_CHOOSER_CONTENT";
      
      public static const FURNI_CHOOSER_CONTENT_ADD:String = "RWCCE_FURNI_CHOOSER_CONTENT_ADD";
      
      private var _items:Array;
      
      private var _SafeStr_9742:Boolean;
      
      public function RoomWidgetChooserContentEvent(param1:String, param2:Array, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _items = param2.slice();
         _SafeStr_9742 = param3;
      }
      
      public function get items() : Array
      {
         return _items;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _SafeStr_9742;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9742 = "_-Q1Y"
 */
