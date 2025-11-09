package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class JumpBy extends Interval
   {
      
      protected var _SafeStr_9280:int;
      
      protected var _SafeStr_9146:int;
      
      protected var _SafeStr_8123:Number;
      
      protected var _SafeStr_8273:Number;
      
      protected var _SafeStr_2160:Number;
      
      protected var _SafeStr_9794:int;
      
      public function JumpBy(param1:_SafeCls_5959, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         super(param1,param2);
         _SafeStr_8123 = param3;
         _SafeStr_8273 = param4;
         _SafeStr_2160 = -param5;
         _SafeStr_9794 = param6;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_9280 = target.x;
         _SafeStr_9146 = target.y;
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         target.x = _SafeStr_9280 + _SafeStr_8123 * param1;
         target.y = _SafeStr_9146 + _SafeStr_2160 * Math.abs(Math.sin(param1 * 3.141592653589793 * _SafeStr_9794)) + _SafeStr_8273 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_8123 = "_-PY"
 * @identifier _SafeStr_8273 = "_-R8"
 * @identifier _SafeStr_9146 = "_-By"
 * @identifier _SafeStr_9280 = "_-b1f"
 * @identifier _SafeStr_9794 = "_-D1z"
 */
