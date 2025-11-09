package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetFigureUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_FIGURE_UPDATE:String = "RSPFUE_PET_FIGURE_UPDATE";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_2519:String;
      
      public function RoomSessionPetFigureUpdateEvent(param1:IRoomSession, param2:int, param3:String, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_PET_FIGURE_UPDATE",param1,param4,param5);
         _SafeStr_2601 = param2;
         _SafeStr_2519 = param3;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2601 = "_-Zd"
 */
