package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetBreedingEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10505:int = 0;
      
      public static const _SafeStr_10546:int = 1;
      
      public static const TYPE_ACCEPT:int = 2;
      
      public static const TYPE_REQUEST:int = 3;
      
      public static const PET_BREEDING:String = "RWPPBE_PET_BREEDING_";
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_3690:int;
      
      private var _SafeStr_3231:int;
      
      public function RoomWidgetPetBreedingEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("RWPPBE_PET_BREEDING_",param1,param2);
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_2288 = param1;
      }
      
      public function get ownPetId() : int
      {
         return _SafeStr_3690;
      }
      
      public function set ownPetId(param1:int) : void
      {
         _SafeStr_3690 = param1;
      }
      
      public function get otherPetId() : int
      {
         return _SafeStr_3231;
      }
      
      public function set otherPetId(param1:int) : void
      {
         _SafeStr_3231 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_3231 = "_-8A"
 * @identifier _SafeStr_3690 = "_-iU"
 * @identifier _SafeStr_10505 = "_-O2m"
 * @identifier _SafeStr_10546 = "_-44"
 */
