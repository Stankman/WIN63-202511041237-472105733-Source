package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Combo extends Motion
   {
      
      private var _SafeStr_7516:Vector.<Motion> = new Vector.<Motion>();
      
      private var _SafeStr_8728:Vector.<Motion> = new Vector.<Motion>();
      
      public function Combo(... rest)
      {
         for each(var _loc2_ in rest)
         {
            _SafeStr_7516.push(_loc2_);
         }
         super(_SafeStr_7516.length > 0 ? _SafeStr_7516[0].target : null);
      }
      
      override friend function start() : void
      {
         super.friend::start();
         for each(var _loc1_ in _SafeStr_7516)
         {
            _loc1_.friend::start();
         }
      }
      
      override friend function tick(param1:int) : void
      {
         var _loc2_:Motion = null;
         super.friend::tick(param1);
         while(true)
         {
            _loc2_ = _SafeStr_8728.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_7516.splice(_SafeStr_8728.indexOf(_loc2_),1);
            if(_loc2_.running)
            {
               _loc2_.friend::stop();
            }
         }
         for each(_loc2_ in _SafeStr_7516)
         {
            if(_loc2_.running)
            {
               _loc2_.friend::tick(param1);
            }
            if(_loc2_.complete)
            {
               _SafeStr_8728.push(_loc2_);
            }
         }
         if(_SafeStr_7516.length > 0)
         {
            for each(_loc2_ in _SafeStr_7516)
            {
               _SafeStr_2479 = _loc2_.target;
               if(_SafeStr_2479 && !_SafeStr_2479.disposed)
               {
                  break;
               }
            }
            _SafeStr_6745 = false;
         }
         else
         {
            _SafeStr_6745 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2479 = "_-B17"
 * @identifier _SafeStr_6745 = "_-AS"
 * @identifier _SafeStr_7516 = "_-M1E"
 * @identifier _SafeStr_8728 = "_-cG"
 */
