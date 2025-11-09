package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Ease extends Interval
   {
      
      protected var _SafeStr_8481:Interval;
      
      public function Ease(param1:Interval)
      {
         super(param1.target,param1.duration);
         _SafeStr_8481 = param1;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_8481.friend::start();
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         _SafeStr_8481.friend::update(param1);
      }
      
      override friend function stop() : void
      {
         super.friend::stop();
         _SafeStr_8481.friend::stop();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8481 = "_-82B"
 */
