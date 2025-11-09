package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectHSLColorEnableEvent extends RoomObjectEvent
   {
      
      public static const ROOM_BACKGROUND_COLOR:String = "ROHSLCEE_ROOM_BACKGROUND_COLOR";
      
      private var _SafeStr_9426:Boolean;
      
      private var _SafeStr_3328:int;
      
      private var _SafeStr_3412:int;
      
      private var _SafeStr_3326:int;
      
      public function RoomObjectHSLColorEnableEvent(param1:String, param2:IRoomObject, param3:Boolean, param4:int, param5:int, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param7,param8);
         _SafeStr_9426 = param3;
         _SafeStr_3328 = param4;
         _SafeStr_3412 = param5;
         _SafeStr_3326 = param6;
      }
      
      public function get enable() : Boolean
      {
         return _SafeStr_9426;
      }
      
      public function get hue() : int
      {
         return _SafeStr_3328;
      }
      
      public function get saturation() : int
      {
         return _SafeStr_3412;
      }
      
      public function get lightness() : int
      {
         return _SafeStr_3326;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3326 = "_-x18"
 * @identifier _SafeStr_3328 = "_-Yg"
 * @identifier _SafeStr_3412 = "_-ri"
 * @identifier _SafeStr_9426 = "_-D1d"
 */
