package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetConfirmPetBreedingEvent extends RoomWidgetUpdateEvent
   {
      
      public static const CONFIRM_PET_BREEDING:String = "RWPPBE_CONFIRM_PET_BREEDING_";
      
      private var _SafeStr_2671:int;
      
      private var _pet1:ConfirmPetBreedingPetData;
      
      private var _pet2:ConfirmPetBreedingPetData;
      
      private var _SafeStr_2790:Array;
      
      private var _SafeStr_9637:int;
      
      public function RoomWidgetConfirmPetBreedingEvent(param1:int, param2:ConfirmPetBreedingPetData, param3:ConfirmPetBreedingPetData, param4:Array, param5:int, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWPPBE_CONFIRM_PET_BREEDING_",param6,param7);
         _SafeStr_2671 = param1;
         _pet1 = param2;
         _pet2 = param3;
         _SafeStr_2790 = param4;
         _SafeStr_9637 = param5;
      }
      
      public function get rarityCategories() : Array
      {
         return _SafeStr_2790;
      }
      
      public function get nestId() : int
      {
         return _SafeStr_2671;
      }
      
      public function get pet1() : ConfirmPetBreedingPetData
      {
         return _pet1;
      }
      
      public function get pet2() : ConfirmPetBreedingPetData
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
 * @identifier _SafeStr_2671 = "_-p1C"
 * @identifier _SafeStr_2790 = "_-91I"
 * @identifier _SafeStr_9637 = "_-026"
 */
