package com.sulake.habbo.session.events
{
   import _SafePkg_270._SafeCls_1957;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetBreedingResultEvent extends RoomSessionEvent
   {
      
      public static const PET_BREEDING_RESULT:String = "RSPFUE_PET_BREEDING_RESULT";
      
      private var _SafeStr_3222:_SafeCls_1957;
      
      private var _SafeStr_3602:_SafeCls_1957;
      
      public function RoomSessionPetBreedingResultEvent(param1:IRoomSession, param2:_SafeCls_1957, param3:_SafeCls_1957, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_PET_BREEDING_RESULT",param1,param4,param5);
         _SafeStr_3222 = param2;
         _SafeStr_3602 = param3;
      }
      
      public function get resultData() : _SafeCls_1957
      {
         return _SafeStr_3222;
      }
      
      public function get otherResultData() : _SafeCls_1957
      {
         return _SafeStr_3602;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1957 = "_-D2b"
 * @identifier _SafePkg_270 = "_-H24"
 * @identifier _SafeStr_3222 = "_-mG"
 * @identifier _SafeStr_3602 = "_-My"
 */
