package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionUserFigureUpdateEvent extends RoomSessionEvent
   {
      
      public static const USER_FIGURE:String = "RSUBE_FIGURE";
      
      private var _SafeStr_2533:int = 0;
      
      private var _SafeStr_2519:String = "";
      
      private var _SafeStr_2253:String = "";
      
      private var _customInfo:String = "";
      
      private var _achievementScore:int;
      
      public function RoomSessionUserFigureUpdateEvent(param1:IRoomSession, param2:int, param3:String, param4:String, param5:String, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super("RSUBE_FIGURE",param1,param7,param8);
         _SafeStr_2533 = param2;
         _SafeStr_2519 = param3;
         _SafeStr_2253 = param4;
         _customInfo = param5;
         _achievementScore = param6;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get customInfo() : String
      {
         return _customInfo;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
