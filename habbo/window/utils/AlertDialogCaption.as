package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.utils._SafeCls_6190;
   
   public class AlertDialogCaption implements _SafeCls_6190
   {
      
      private var _text:String;
      
      private var _SafeStr_8883:String;
      
      private var _SafeStr_3008:Boolean;
      
      public function AlertDialogCaption(param1:String, param2:String, param3:Boolean)
      {
         super();
         _text = param1;
         _SafeStr_8883 = param2;
         _SafeStr_3008 = param3;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function get toolTip() : String
      {
         return _SafeStr_8883;
      }
      
      public function set toolTip(param1:String) : void
      {
         _SafeStr_8883 = param1;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _SafeStr_3008 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6190 = "_-027"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_8883 = "_-wQ"
 */
