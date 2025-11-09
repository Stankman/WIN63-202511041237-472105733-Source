package com.sulake.habbo.roomevents.wired_setup.addons.levelupper
{
   public class LinearLevelUpper extends AbstractLevelUpConfig
   {
      
      private var _SafeStr_10142:int;
      
      private var _SafeStr_2991:int;
      
      public function LinearLevelUpper(param1:int, param2:int)
      {
         super();
         this._SafeStr_10142 = param1;
         this._SafeStr_2991 = param2;
      }
      
      override public function get maxLevel() : int
      {
         return _SafeStr_2991;
      }
      
      override public function xpForLevel(param1:int) : Number
      {
         if(param1 <= 1)
         {
            return 0;
         }
         return _SafeStr_10142 * (param1 - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2991 = "_-N1G"
 * @identifier _SafeStr_10142 = "_-K2O"
 */
