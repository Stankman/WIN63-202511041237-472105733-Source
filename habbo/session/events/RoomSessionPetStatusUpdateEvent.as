package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetStatusUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_STATUS_UPDATE:String = "RSPFUE_PET_STATUS_UPDATE";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_3060:Boolean;
      
      private var _SafeStr_2965:Boolean;
      
      private var _SafeStr_2959:Boolean;
      
      private var _SafeStr_3509:Boolean;
      
      public function RoomSessionPetStatusUpdateEvent(param1:IRoomSession, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean = false, param8:Boolean = false)
      {
         super("RSPFUE_PET_STATUS_UPDATE",param1,param7,param8);
         _SafeStr_2601 = param2;
         _SafeStr_3060 = param3;
         _SafeStr_2965 = param4;
         _SafeStr_2959 = param5;
         _SafeStr_3509 = param6;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_3060;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_2965;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_2959;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_3509;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2959 = "_-DM"
 * @identifier _SafeStr_2965 = "_-c1p"
 * @identifier _SafeStr_3060 = "_-51H"
 * @identifier _SafeStr_3509 = "_-F2P"
 */
