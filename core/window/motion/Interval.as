package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class Interval extends Motion
   {
      
      private var _SafeStr_9546:int;
      
      private var _SafeStr_2567:int;
      
      public function Interval(param1:_SafeCls_5959, param2:int)
      {
         super(param1);
         _SafeStr_6745 = false;
         _SafeStr_2567 = param2;
      }
      
      public function get duration() : int
      {
         return _SafeStr_2567;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_6745 = false;
         _SafeStr_9546 = getTimer();
      }
      
      final override friend function tick(param1:int) : void
      {
         var _loc2_:Number = (param1 - _SafeStr_9546) / _SafeStr_2567;
         if(_loc2_ < 1)
         {
            friend::update(_loc2_);
         }
         else
         {
            friend::update(1);
            _SafeStr_6745 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2567 = "_-Ji"
 * @identifier _SafeStr_6745 = "_-AS"
 * @identifier _SafeStr_9546 = "_-O1f"
 */
