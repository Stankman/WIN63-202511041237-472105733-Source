package com.sulake.habbo.navigator
{
   import com.sulake.core.window.components.ITextWindow;
   
   public class _SafeCls_6445 implements _SafeCls_6382
   {
      
      private var _value:String;
      
      private var _text:ITextWindow;
      
      private var _SafeStr_6932:int;
      
      public function _SafeCls_6445()
      {
         super();
      }
      
      public function test(param1:int) : Boolean
      {
         _text.text = _value.substring(0,param1) + "...";
         return _text.textHeight > _SafeStr_6932;
      }
      
      public function beforeSearch(param1:String, param2:ITextWindow, param3:int) : void
      {
         _value = param1;
         _text = param2;
         _SafeStr_6932 = param3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6382 = "_-yn"
 * @identifier _SafeCls_6445 = "_-T1y"
 * @identifier _SafeStr_6932 = "_-C2v"
 */
