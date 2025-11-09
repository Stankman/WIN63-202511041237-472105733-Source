package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class Motion
   {
      
      protected var _SafeStr_2479:_SafeCls_5959;
      
      protected var _SafeStr_2202:Boolean;
      
      protected var _SafeStr_6745:Boolean = true;
      
      protected var _SafeStr_3232:String;
      
      public function Motion(param1:_SafeCls_5959)
      {
         super();
         _SafeStr_2479 = param1;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_2202 && _SafeStr_2479 && !_SafeStr_2479.disposed;
      }
      
      public function get complete() : Boolean
      {
         return _SafeStr_6745;
      }
      
      public function set target(param1:_SafeCls_5959) : void
      {
         _SafeStr_2479 = param1;
      }
      
      public function get target() : _SafeCls_5959
      {
         return _SafeStr_2479;
      }
      
      public function set tag(param1:String) : void
      {
         _SafeStr_3232 = param1;
      }
      
      public function get tag() : String
      {
         return _SafeStr_3232;
      }
      
      friend function start() : void
      {
         _SafeStr_2202 = true;
      }
      
      friend function update(param1:Number) : void
      {
      }
      
      friend function stop() : void
      {
         _SafeStr_2479 = null;
         _SafeStr_2202 = false;
      }
      
      friend function tick(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_2479 = "_-B17"
 * @identifier _SafeStr_3232 = "_-x1Z"
 * @identifier _SafeStr_6745 = "_-AS"
 */
