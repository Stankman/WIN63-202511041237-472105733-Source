package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPresentEvent extends RoomSessionEvent
   {
      
      public static const ROOM_SESSION_PRESENT_OPENED:String = "RSPE_PRESENT_OPENED";
      
      private var _SafeStr_2592:int = 0;
      
      private var _SafeStr_2250:String = "";
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_3611:int = 0;
      
      private var _SafeStr_3707:String = "";
      
      private var _placedInRoom:Boolean;
      
      private var _petFigureString:String;
      
      public function RoomSessionPresentEvent(param1:String, param2:IRoomSession, param3:int, param4:String, param5:String, param6:int, param7:String, param8:Boolean, param9:String, param10:Boolean = false, param11:Boolean = false)
      {
         super(param1,param2,param10,param11);
         _SafeStr_2592 = param3;
         _SafeStr_2250 = param4;
         _SafeStr_2574 = param5;
         _SafeStr_3611 = param6;
         _SafeStr_3707 = param7;
         _placedInRoom = param8;
         _petFigureString = param9;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_2250;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get placedItemId() : int
      {
         return _SafeStr_3611;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function get placedItemType() : String
      {
         return _SafeStr_3707;
      }
      
      public function get petFigureString() : String
      {
         return _petFigureString;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_3611 = "_-F2l"
 * @identifier _SafeStr_3707 = "_-B1e"
 */
