package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Callback extends Motion
   {
      
      protected var _callback:Function;
      
      public function Callback(param1:Function)
      {
         _callback = param1;
         super(null);
      }
      
      override public function get running() : Boolean
      {
         return _SafeStr_2202 && _callback != null;
      }
      
      override friend function tick(param1:int) : void
      {
         super.friend::tick(param1);
         if(_callback != null)
         {
            _callback(this);
            _callback = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2202 = "_-A1C"
 */
