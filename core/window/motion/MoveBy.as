package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_5959;
   
   use namespace friend;
   
   public class MoveBy extends MoveTo
   {
      
      public function MoveBy(param1:_SafeCls_5959, param2:int, param3:int, param4:int)
      {
         super(param1,param2,param3,param4);
      }
      
      override friend function start() : void
      {
         _SafeStr_8400 = target.x + _SafeStr_8400;
         _SafeStr_8494 = target.y + _SafeStr_8494;
         super.friend::start();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_8400 = "_-p1g"
 * @identifier _SafeStr_8494 = "_-B11"
 */
