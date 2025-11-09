package com.sulake.core.window.motion
{
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class Wait extends Motion
   {
      
      private var _SafeStr_9546:int;
      
      private var _SafeStr_9827:int;
      
      public function Wait(param1:int)
      {
         super(null);
         _SafeStr_9827 = param1;
      }
      
      override public function get running() : Boolean
      {
         return _SafeStr_2202;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_6745 = false;
         _SafeStr_9546 = getTimer();
      }
      
      override friend function tick(param1:int) : void
      {
         _SafeStr_6745 = param1 - _SafeStr_9546 >= _SafeStr_9827;
         if(_SafeStr_6745)
         {
            friend::stop();
         }
         super.friend::tick(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_6745 = "_-AS"
 * @identifier _SafeStr_9546 = "_-O1f"
 * @identifier _SafeStr_9827 = "_-ur"
 */
