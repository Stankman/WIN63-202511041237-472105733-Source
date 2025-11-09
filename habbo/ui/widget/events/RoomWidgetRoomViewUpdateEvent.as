package com.sulake.habbo.ui.widget.events
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomWidgetRoomViewUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const ROOM_VIEW_SIZE_CHANGED:String = "RWRVUE_ROOM_VIEW_SIZE_CHANGED";
      
      public static const ROOM_VIEW_SCALE_CHANGED:String = "RWRVUE_ROOM_VIEW_SCALE_CHANGED";
      
      public static const ROOM_VIEW_POSITION_CHANGED:String = "RWRVUE_ROOM_VIEW_POSITION_CHANGED";
      
      private var _SafeStr_9147:Rectangle;
      
      private var _SafeStr_9199:Point;
      
      private var _SafeStr_3537:Number = 0;
      
      public function RoomWidgetRoomViewUpdateEvent(param1:String, param2:Rectangle = null, param3:Point = null, param4:Number = 0, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_9147 = param2;
         _SafeStr_9199 = param3;
         _SafeStr_3537 = param4;
      }
      
      public function get rect() : Rectangle
      {
         if(_SafeStr_9147 != null)
         {
            return _SafeStr_9147.clone();
         }
         return null;
      }
      
      public function get positionDelta() : Point
      {
         if(_SafeStr_9199 != null)
         {
            return _SafeStr_9199.clone();
         }
         return null;
      }
      
      public function get scale() : Number
      {
         return _SafeStr_3537;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_9147 = "_-C2D"
 * @identifier _SafeStr_9199 = "_-9J"
 */
