package com.sulake.habbo.session.events
{
   import _SafePkg_270._SafeCls_2003;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionConfirmPetBreedingEvent extends RoomSessionEvent
   {
      
      public static const CONFIRM_PET_BREEDING:String = "RSPFUE_CONFIRM_PET_BREEDING";
      
      private var _SafeStr_2671:int;
      
      private var _pet1:_SafeCls_2003;
      
      private var _pet2:_SafeCls_2003;
      
      private var _SafeStr_2790:Array;
      
      private var _SafeStr_9637:int;
      
      public function RoomSessionConfirmPetBreedingEvent(param1:IRoomSession, param2:int, param3:_SafeCls_2003, param4:_SafeCls_2003, param5:Array, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super("RSPFUE_CONFIRM_PET_BREEDING",param1,param7,param8);
         _SafeStr_2671 = param2;
         _pet1 = param3;
         _pet2 = param4;
         _SafeStr_2790 = param5;
         _SafeStr_9637 = param6;
      }
      
      public function get rarityCategories() : Array
      {
         return _SafeStr_2790;
      }
      
      public function get nestId() : int
      {
         return _SafeStr_2671;
      }
      
      public function get pet1() : _SafeCls_2003
      {
         return _pet1;
      }
      
      public function get pet2() : _SafeCls_2003
      {
         return _pet2;
      }
      
      public function get resultPetTypeId() : int
      {
         return _SafeStr_9637;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2003 = "_-J2h"
 * @identifier _SafePkg_270 = "_-H24"
 * @identifier _SafeStr_2671 = "_-p1C"
 * @identifier _SafeStr_2790 = "_-91I"
 * @identifier _SafeStr_9637 = "_-026"
 */
