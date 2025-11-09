package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionConfirmPetBreedingResultEvent extends RoomSessionEvent
   {
      
      public static const CONFIRM_PET_BREEDING_RESULT:String = "RSPFUE_CONFIRM_PET_BREEDING_RESULT";
      
      private var _SafeStr_2562:int;
      
      private var _SafeStr_2263:int;
      
      public function RoomSessionConfirmPetBreedingResultEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_CONFIRM_PET_BREEDING_RESULT",param1,param4,param5);
         _SafeStr_2562 = param2;
         _SafeStr_2263 = param3;
      }
      
      public function get breedingNestStuffId() : int
      {
         return _SafeStr_2562;
      }
      
      public function get result() : int
      {
         return _SafeStr_2263;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2263 = "_-32D"
 * @identifier _SafeStr_2562 = "_-VY"
 */
