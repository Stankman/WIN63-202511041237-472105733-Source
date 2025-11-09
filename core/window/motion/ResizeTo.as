package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class ResizeTo extends Interval
   {
      
      protected var _SafeStr_9194:Number;
      
      protected var _SafeStr_9176:Number;
      
      protected var _SafeStr_9895:Number;
      
      protected var _SafeStr_10004:Number;
      
      protected var _SafeStr_9802:Number;
      
      protected var _SafeStr_9780:Number;
      
      public function ResizeTo(param1:_SafeCls_5959, param2:int, param3:int, param4:int)
      {
         super(param1,param2);
         _SafeStr_9895 = param3;
         _SafeStr_10004 = param4;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_9194 = target.width;
         _SafeStr_9176 = target.height;
         _SafeStr_9802 = _SafeStr_9895 - _SafeStr_9194;
         _SafeStr_9780 = _SafeStr_10004 - _SafeStr_9176;
      }
      
      override friend function update(param1:Number) : void
      {
         target.width = _SafeStr_9194 + _SafeStr_9802 * param1;
         target.height = _SafeStr_9176 + _SafeStr_9780 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_9176 = "_-Ab"
 * @identifier _SafeStr_9194 = "_-V1t"
 * @identifier _SafeStr_9780 = "_-t1Z"
 * @identifier _SafeStr_9802 = "_-91y"
 * @identifier _SafeStr_9895 = "_-j18"
 * @identifier _SafeStr_10004 = "_-IG"
 */
