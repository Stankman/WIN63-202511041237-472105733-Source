package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class EaseOut extends EaseRate
   {
      
      public function EaseOut(param1:Interval, param2:Number)
      {
         super(param1,param2);
      }
      
      override friend function update(param1:Number) : void
      {
         _SafeStr_8481.friend::update(Math.pow(param1,1 / _SafeStr_9681));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8481 = "_-82B"
 * @identifier _SafeStr_9681 = "_-s1w"
 */
