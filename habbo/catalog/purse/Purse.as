package com.sulake.habbo.catalog.purse
{
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class Purse implements _SafeCls_5994
   {
      
      private var _SafeStr_9991:int = 0;
      
      private var _SafeStr_8446:Dictionary = new Dictionary();
      
      private var _SafeStr_9133:int = 0;
      
      private var _SafeStr_9129:int = 0;
      
      private var _SafeStr_3391:Boolean = false;
      
      private var _SafeStr_3669:int = 0;
      
      private var _SafeStr_3544:int = 0;
      
      private var _isExpiring:Boolean = false;
      
      private var _SafeStr_3172:int = 0;
      
      private var _SafeStr_3022:int;
      
      private var _SafeStr_6785:int;
      
      private var _SafeStr_2635:int = 0;
      
      private var _SafeStr_2549:int = 0;
      
      public function Purse()
      {
         super();
      }
      
      public function get credits() : int
      {
         return _SafeStr_9991;
      }
      
      public function set credits(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9991 = param1;
      }
      
      public function get clubDays() : int
      {
         return _SafeStr_9133;
      }
      
      public function set clubDays(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9133 = param1;
      }
      
      public function get clubPeriods() : int
      {
         return _SafeStr_9129;
      }
      
      public function set clubPeriods(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_9129 = param1;
      }
      
      public function get hasClubLeft() : Boolean
      {
         return _SafeStr_9133 > 0 || _SafeStr_9129 > 0;
      }
      
      public function get isVIP() : Boolean
      {
         return _SafeStr_3391;
      }
      
      public function get isExpiring() : Boolean
      {
         return _isExpiring;
      }
      
      public function set isExpiring(param1:Boolean) : void
      {
         _isExpiring = param1;
      }
      
      public function set isVIP(param1:Boolean) : void
      {
         _SafeStr_3391 = param1;
      }
      
      public function get pastClubDays() : int
      {
         return _SafeStr_3669;
      }
      
      public function set pastClubDays(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3669 = param1;
      }
      
      public function get pastVipDays() : int
      {
         return _SafeStr_3544;
      }
      
      public function set pastVipDays(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3544 = param1;
      }
      
      public function get activityPoints() : Dictionary
      {
         return _SafeStr_8446;
      }
      
      public function set activityPoints(param1:Dictionary) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_8446 = param1;
      }
      
      public function getActivityPointsForType(param1:int) : int
      {
         return _SafeStr_8446[param1];
      }
      
      public function set minutesUntilExpiration(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3172 = param1;
      }
      
      public function get minutesUntilExpiration() : int
      {
         var _loc1_:int = (getTimer() - _SafeStr_6785) / 60000;
         var _loc2_:int = _SafeStr_3172 - _loc1_;
         return _loc2_ > 0 ? _loc2_ : 0;
      }
      
      public function set minutesSinceLastModified(param1:int) : void
      {
         _SafeStr_6785 = getTimer();
         _SafeStr_3022 = param1;
      }
      
      public function get minutesSinceLastModified() : int
      {
         return _SafeStr_3022;
      }
      
      public function get lastUpdated() : int
      {
         return _SafeStr_6785;
      }
      
      public function get emeraldBalance() : int
      {
         return _SafeStr_2635;
      }
      
      public function set emeraldBalance(param1:int) : void
      {
         _SafeStr_2635 = param1;
      }
      
      public function get silverBalance() : int
      {
         return _SafeStr_2549;
      }
      
      public function set silverBalance(param1:int) : void
      {
         _SafeStr_2549 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeStr_2549 = "_-O14"
 * @identifier _SafeStr_2635 = "_-m1y"
 * @identifier _SafeStr_3022 = "_-01N"
 * @identifier _SafeStr_3172 = "_-c1A"
 * @identifier _SafeStr_3391 = "_-A2h"
 * @identifier _SafeStr_3544 = "_-vU"
 * @identifier _SafeStr_3669 = "_-l1H"
 * @identifier _SafeStr_6785 = "_-Q13"
 * @identifier _SafeStr_8446 = "_-A2M"
 * @identifier _SafeStr_9129 = "_-T1D"
 * @identifier _SafeStr_9133 = "_-x1P"
 * @identifier _SafeStr_9991 = "_-KZ"
 */
