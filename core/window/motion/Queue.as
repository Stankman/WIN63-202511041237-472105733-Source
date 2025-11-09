package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Queue extends Motion
   {
      
      private var _SafeStr_6852:Motion;
      
      private var _SafeStr_2197:Vector.<Motion> = new Vector.<Motion>();
      
      public function Queue(... rest)
      {
         super(rest ? Motion(rest[0]).target : null);
         for each(var _loc2_ in rest)
         {
            _SafeStr_2197.push(_loc2_);
         }
         _SafeStr_6852 = rest[0];
         _SafeStr_6745 = _SafeStr_6852 == null;
      }
      
      override public function get running() : Boolean
      {
         return _SafeStr_2202 && _SafeStr_6852 ? _SafeStr_6852.running : false;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_6852.friend::start();
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         if(_SafeStr_6852.running)
         {
            _SafeStr_6852.friend::update(param1);
         }
      }
      
      override friend function stop() : void
      {
         super.friend::stop();
         _SafeStr_6852.friend::stop();
      }
      
      override friend function tick(param1:int) : void
      {
         var _loc2_:int = 0;
         super.friend::tick(param1);
         _SafeStr_6852.friend::tick(param1);
         if(_SafeStr_6852.complete)
         {
            _SafeStr_6852.friend::stop();
            _loc2_ = int(_SafeStr_2197.indexOf(_SafeStr_6852));
            if(_loc2_ < _SafeStr_2197.length - 1)
            {
               _SafeStr_6852 = _SafeStr_2197[_loc2_ + 1];
               _SafeStr_2479 = _SafeStr_6852.target;
               _SafeStr_6852.friend::start();
            }
            else
            {
               _SafeStr_6745 = true;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2197 = "_-M2k"
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_2479 = "_-B17"
 * @identifier _SafeStr_6745 = "_-AS"
 * @identifier _SafeStr_6852 = "_-QL"
 */
