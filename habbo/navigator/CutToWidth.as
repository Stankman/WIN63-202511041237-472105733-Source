package com.sulake.habbo.navigator
{
   import com.sulake.core.window.components.ITextWindow;
   
   public class CutToWidth implements _SafeCls_6382
   {
      
      private var _value:String;
      
      private var _text:ITextWindow;
      
      private var _maxWidth:int;
      
      public function CutToWidth()
      {
         super();
      }
      
      public function test(param1:int) : Boolean
      {
         _text.text = _value.substring(0,param1) + "...";
         return _text.textWidth > _maxWidth;
      }
      
      public function beforeSearch(param1:String, param2:ITextWindow, param3:int) : void
      {
         _value = param1;
         _text = param2;
         _maxWidth = param3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6382 = "_-yn"
 */
