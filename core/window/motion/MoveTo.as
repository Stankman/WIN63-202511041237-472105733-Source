package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class MoveTo extends Interval
   {
      
      protected var _SafeStr_9280:Number;
      
      protected var _SafeStr_9146:Number;
      
      protected var _SafeStr_8400:Number;
      
      protected var _SafeStr_8494:Number;
      
      protected var _SafeStr_8123:Number;
      
      protected var _SafeStr_8273:Number;
      
      public function MoveTo(param1:_SafeCls_5959, param2:int, param3:int, param4:int)
      {
         super(param1,param2);
         _SafeStr_8400 = param3;
         _SafeStr_8494 = param4;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_9280 = target.x;
         _SafeStr_9146 = target.y;
         _SafeStr_8123 = _SafeStr_8400 - _SafeStr_9280;
         _SafeStr_8273 = _SafeStr_8494 - _SafeStr_9146;
      }
      
      override friend function update(param1:Number) : void
      {
         target.x = _SafeStr_9280 + _SafeStr_8123 * param1;
         target.y = _SafeStr_9146 + _SafeStr_8273 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_8123 = "_-PY"
 * @identifier _SafeStr_8273 = "_-R8"
 * @identifier _SafeStr_8400 = "_-p1g"
 * @identifier _SafeStr_8494 = "_-B11"
 * @identifier _SafeStr_9146 = "_-By"
 * @identifier _SafeStr_9280 = "_-b1f"
 */
