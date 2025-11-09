package com.sulake.habbo.avatar.structure.animation
{
   public class AnimationActionPart
   {
      
      private var _SafeStr_6788:Array;
      
      public function AnimationActionPart(param1:XML)
      {
         super();
         _SafeStr_6788 = [];
         for each(var _loc3_ in param1.frame)
         {
            _SafeStr_6788.push(new AnimationFrame(_loc3_));
            var _loc2_:int = parseInt(_loc3_.@repeats);
         }
      }
      
      public function get frames() : Array
      {
         return _SafeStr_6788;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6788 = "_-V1k"
 */
