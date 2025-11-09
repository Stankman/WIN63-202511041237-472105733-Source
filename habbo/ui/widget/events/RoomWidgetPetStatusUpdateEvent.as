package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetStatusUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_STATUS_UPDATE:String = "RWPIUE_PET_STATUS_UPDATE";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_3060:Boolean;
      
      private var _SafeStr_2965:Boolean;
      
      private var _SafeStr_2959:Boolean;
      
      private var _SafeStr_3509:Boolean;
      
      public function RoomWidgetPetStatusUpdateEvent(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWPIUE_PET_STATUS_UPDATE",param6,param7);
         _SafeStr_2601 = param1;
         _SafeStr_3060 = param2;
         _SafeStr_2965 = param3;
         _SafeStr_2959 = param4;
         _SafeStr_3509 = param5;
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
