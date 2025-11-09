package com.sulake.habbo.ui.widget.infostand
{
   import flash.utils.Dictionary;
   
   public class CommandConfiguration
   {
      
      private var _SafeStr_9822:Array;
      
      private var _SafeStr_2408:Dictionary = new Dictionary();
      
      public function CommandConfiguration(param1:Array, param2:Array)
      {
         super();
         _SafeStr_9822 = param1;
         while(0 < param2.length)
         {
            var _loc4_:int = int(param2[0]);
            _SafeStr_2408[0] = true;
            _loc3_++;
         }
      }
      
      public function get allCommandIds() : Array
      {
         return _SafeStr_9822;
      }
      
      public function isEnabled(param1:int) : Boolean
      {
         return _SafeStr_2408[param1] != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2408 = "_-h1W"
 * @identifier _SafeStr_9822 = "_-V0"
 */
