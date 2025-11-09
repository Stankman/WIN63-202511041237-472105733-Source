package com.sulake.habbo.roomevents.wired_setup.addons.levelupper
{
   public class ExponentialLevelUpper extends AbstractLevelUpConfig
   {
      
      private var _SafeStr_9773:int;
      
      private var _strength:Number;
      
      private var _SafeStr_2991:int;
      
      public function ExponentialLevelUpper(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_9773 = param1;
         _strength = param2 / 100;
         _SafeStr_2991 = param3;
      }
      
      override public function get maxLevel() : int
      {
         return _SafeStr_2991;
      }
      
      override public function xpForLevel(param1:int) : Number
      {
         if(param1 < 1)
         {
            return 0;
         }
         return _SafeStr_9773 * ((Math.pow(1 + _strength,param1 - 1) - 1 + 1e-9) / _strength);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2991 = "_-N1G"
 * @identifier _SafeStr_9773 = "_-DF"
 */
