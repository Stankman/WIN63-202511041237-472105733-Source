package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetBreedingEvent extends RoomSessionEvent
   {
      
      public static const PET_BREEDING:String = "RSPFUE_PET_BREEDING";
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_3690:int;
      
      private var _SafeStr_3231:int;
      
      public function RoomSessionPetBreedingEvent(param1:IRoomSession, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSPFUE_PET_BREEDING",param1,param5,param6);
         _SafeStr_2288 = param2;
         _SafeStr_3690 = param3;
         _SafeStr_3231 = param4;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get ownPetId() : int
      {
         return _SafeStr_3690;
      }
      
      public function get otherPetId() : int
      {
         return _SafeStr_3231;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_3231 = "_-8A"
 * @identifier _SafeStr_3690 = "_-iU"
 */
