package com.sulake.core.window.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public class TextMargins implements IMargins, _SafeCls_47
   {
      
      private var _SafeStr_7728:int;
      
      private var _SafeStr_7628:int;
      
      private var _top:int;
      
      private var _SafeStr_7588:int;
      
      private var _callback:Function;
      
      private var _disposed:Boolean = false;
      
      public function TextMargins(param1:int, param2:int, param3:int, param4:int, param5:Function)
      {
         super();
         _SafeStr_7728 = param1;
         _top = param2;
         _SafeStr_7628 = param3;
         _SafeStr_7588 = param4;
         _callback = param5 ?? nullCallback;
      }
      
      public function get left() : int
      {
         return _SafeStr_7728;
      }
      
      public function get right() : int
      {
         return _SafeStr_7628;
      }
      
      public function get top() : int
      {
         return _top;
      }
      
      public function get bottom() : int
      {
         return _SafeStr_7588;
      }
      
      public function set left(param1:int) : void
      {
         _SafeStr_7728 = param1;
         _callback(this);
      }
      
      public function set right(param1:int) : void
      {
         _SafeStr_7628 = param1;
         _callback(this);
      }
      
      public function set top(param1:int) : void
      {
         _top = param1;
         _callback(this);
      }
      
      public function set bottom(param1:int) : void
      {
         _SafeStr_7588 = param1;
         _callback(this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isZeroes() : Boolean
      {
         return _SafeStr_7728 == 0 && _SafeStr_7628 == 0 && _top == 0 && _SafeStr_7588 == 0;
      }
      
      public function assign(param1:int, param2:int, param3:int, param4:int, param5:Function) : void
      {
         _SafeStr_7728 = param1;
         _top = param2;
         _SafeStr_7628 = param3;
         _SafeStr_7588 = param4;
         _callback = param5 ?? nullCallback;
      }
      
      public function clone(param1:Function) : TextMargins
      {
         return new TextMargins(_SafeStr_7728,_top,_SafeStr_7628,_SafeStr_7588,param1);
      }
      
      public function dispose() : void
      {
         _callback = null;
         _disposed = true;
      }
      
      private function nullCallback(param1:IMargins) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_7588 = "_-pW"
 * @identifier _SafeStr_7628 = "_-M1K"
 * @identifier _SafeStr_7728 = "_-rf"
 */
