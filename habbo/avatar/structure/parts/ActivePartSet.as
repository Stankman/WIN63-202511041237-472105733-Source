package com.sulake.habbo.avatar.structure.parts
{
   public class ActivePartSet
   {
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_6853:Array;
      
      public function ActivePartSet(param1:XML)
      {
         super();
         _SafeStr_2485 = String(param1.@id);
         _SafeStr_6853 = [];
         for each(var _loc2_ in param1.activePart)
         {
            _SafeStr_6853.push(String(_loc2_["set-type"]));
         }
      }
      
      public function get parts() : Array
      {
         return _SafeStr_6853;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6853 = "_-fE"
 */
