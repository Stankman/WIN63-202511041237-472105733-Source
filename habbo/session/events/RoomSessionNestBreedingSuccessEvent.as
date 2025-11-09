package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionNestBreedingSuccessEvent extends RoomSessionEvent
   {
      
      public static const NEST_BREEDING_SUCCESS:String = "RSPFUE_NEST_BREEDING_SUCCESS";
      
      private var _SafeStr_2736:int;
      
      private var _SafeStr_2601:int;
      
      public function RoomSessionNestBreedingSuccessEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_NEST_BREEDING_SUCCESS",param1,param4,param5);
         _SafeStr_2601 = param2;
         _SafeStr_2736 = param3;
      }
      
      public function get rarityCategory() : int
      {
         return _SafeStr_2736;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2736 = "_-31E"
 */
