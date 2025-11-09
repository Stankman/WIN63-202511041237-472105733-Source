package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectPlaceEvent extends RoomWidgetRoomObjectUpdateEvent
   {
      
      public static const _SafeStr_10573:String = "RWROUE_OBJECT_PLACED";
      
      private var _SafeStr_2982:String = "";
      
      private var _SafeStr_2146:Number = 0;
      
      private var _SafeStr_2143:Number = 0;
      
      private var _SafeStr_2142:Number = 0;
      
      private var _SafeStr_3136:int = 0;
      
      private var _placedInRoom:Boolean = false;
      
      private var _placedOnFloor:Boolean = false;
      
      private var _placedOnWall:Boolean = false;
      
      private var _SafeStr_9484:String = null;
      
      private var _SafeStr_9823:String = null;
      
      public function RoomWidgetRoomObjectPlaceEvent(param1:String, param2:int, param3:int, param4:int, param5:String, param6:Number, param7:Number, param8:Number, param9:int, param10:Boolean, param11:Boolean, param12:Boolean, param13:String, param14:String, param15:Boolean = false, param16:Boolean = false)
      {
         super(param1,param2,param3,param4,param15,param16);
         _SafeStr_2982 = param5;
         _SafeStr_2146 = param6;
         _SafeStr_2143 = param7;
         _SafeStr_2142 = param8;
         _SafeStr_3136 = param9;
         _placedInRoom = param10;
         _placedOnFloor = param11;
         _placedOnWall = param12;
         _SafeStr_9484 = param13;
         _SafeStr_9823 = param14;
      }
      
      public function get wallLocation() : String
      {
         return _SafeStr_2982;
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function get z() : Number
      {
         return _SafeStr_2142;
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function get placedOnFloor() : Boolean
      {
         return _placedOnFloor;
      }
      
      public function get placedOnWall() : Boolean
      {
         return _placedOnWall;
      }
      
      public function get instanceData() : String
      {
         return _SafeStr_9484;
      }
      
      public function get placementSource() : String
      {
         return _SafeStr_9823;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2982 = "_-2Y"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_9484 = "_-02N"
 * @identifier _SafeStr_9823 = "_-r1N"
 * @identifier _SafeStr_10573 = "_-H2Q"
 */
