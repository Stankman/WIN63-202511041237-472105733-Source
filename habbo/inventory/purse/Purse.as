package com.sulake.habbo.inventory.purse
{
   import flash.utils.getTimer;
   
   public class Purse
   {
      
      private var _isExpiring:Boolean = false;
      
      private var _isCitizenshipVipExpiring:Boolean = false;
      
      private var _SafeStr_9133:int = 0;
      
      private var _SafeStr_9129:int = 0;
      
      private var _SafeStr_9996:int = 0;
      
      private var _SafeStr_9884:Boolean = false;
      
      private var _SafeStr_3391:Boolean = false;
      
      private var _SafeStr_3172:int = 0;
      
      private var _SafeStr_3022:int = -1;
      
      private var _SafeStr_6785:int;
      
      public function Purse()
      {
         super();
      }
      
      public function get clubDays() : int
      {
         return _SafeStr_9133;
      }
      
      public function set clubDays(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9133 = Math.max(0,param1);
      }
      
      public function get clubPeriods() : int
      {
         return _SafeStr_9129;
      }
      
      public function set clubPeriods(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9129 = Math.max(0,param1);
      }
      
      public function get clubPastPeriods() : int
      {
         return _SafeStr_9996;
      }
      
      public function set clubPastPeriods(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9996 = Math.max(0,param1);
      }
      
      public function get clubHasEverBeenMember() : Boolean
      {
         return _SafeStr_9884;
      }
      
      public function set clubHasEverBeenMember(param1:Boolean) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9884 = param1;
      }
      
      public function get isVIP() : Boolean
      {
         return _SafeStr_3391;
      }
      
      public function set isVIP(param1:Boolean) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3391 = param1;
      }
      
      public function get minutesUntilExpiration() : int
      {
         var _loc1_:int = (getTimer() - _SafeStr_6785) / 60000;
         var _loc2_:int = _SafeStr_3172 - _loc1_;
         return _loc2_ > 0 ? _loc2_ : 0;
      }
      
      public function set minutesUntilExpiration(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3172 = param1;
      }
      
      public function get clubIsExpiring() : Boolean
      {
         return _isExpiring;
      }
      
      public function set clubIsExpiring(param1:Boolean) : void
      {
         _isExpiring = param1;
      }
      
      public function get citizenshipVipIsExpiring() : Boolean
      {
         return _isCitizenshipVipExpiring;
      }
      
      public function set citizenshipVipIsExpiring(param1:Boolean) : void
      {
         _isCitizenshipVipExpiring = param1;
      }
      
      public function get minutesSinceLastModified() : int
      {
         return _SafeStr_3022;
      }
      
      public function set minutesSinceLastModified(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3022 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3022 = "_-01N"
 * @identifier _SafeStr_3172 = "_-c1A"
 * @identifier _SafeStr_3391 = "_-A2h"
 * @identifier _SafeStr_6785 = "_-Q13"
 * @identifier _SafeStr_9129 = "_-T1D"
 * @identifier _SafeStr_9133 = "_-x1P"
 * @identifier _SafeStr_9884 = "_-1g"
 * @identifier _SafeStr_9996 = "_-01l"
 */
