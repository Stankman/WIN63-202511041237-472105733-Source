package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class DropBounce extends Interval
   {
      
      private var _SafeStr_2160:int;
      
      private var _offset:int;
      
      public function DropBounce(param1:_SafeCls_5959, param2:int, param3:int)
      {
         super(param1,param2);
         _SafeStr_2160 = param3;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _offset = target.y;
         target.y = _offset - _SafeStr_2160;
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         target.y = _offset - _SafeStr_2160 + getBounceOffset(param1) * _SafeStr_2160;
      }
      
      protected function getBounceOffset(param1:Number) : Number
      {
         if(param1 < 0.364)
         {
            return 7.5625 * param1 * param1;
         }
         if(param1 < 0.727)
         {
            param1 -= 0.545;
            return 7.5625 * param1 * param1 + 0.75;
         }
         if(param1 < 0.909)
         {
            param1 -= 0.9091;
            return 7.5625 * param1 * param1 + 0.9375;
         }
         param1 -= 0.955;
         return 7.5625 * param1 * param1 + 0.984375;
      }
      
      override friend function stop() : void
      {
         target.y = _offset;
         super.friend::stop();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2160 = "_-O1k"
 */
