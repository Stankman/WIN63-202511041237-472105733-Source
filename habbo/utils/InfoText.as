package com.sulake.habbo.utils
{
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class InfoText
   {
      
      private var _SafeStr_6647:ITextFieldWindow;
      
      private var _includeInfo:Boolean;
      
      private var _SafeStr_9021:String = "";
      
      public function InfoText(param1:ITextFieldWindow, param2:String = null)
      {
         super();
         _SafeStr_6647 = param1;
         if(param2 != null)
         {
            _includeInfo = true;
            _SafeStr_9021 = param2;
            _SafeStr_6647.text = param2;
         }
         _SafeStr_6647.addEventListener("WE_FOCUSED",onFocus);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6647)
         {
            _SafeStr_6647.dispose();
            _SafeStr_6647 = null;
         }
      }
      
      public function goBackToInitialState() : void
      {
         _SafeStr_6647.text = _SafeStr_9021;
         _includeInfo = true;
      }
      
      public function getText() : String
      {
         return _includeInfo ? "" : _SafeStr_6647.text;
      }
      
      public function setText(param1:String) : void
      {
         _includeInfo = false;
         _SafeStr_6647.text = param1;
      }
      
      public function get input() : ITextFieldWindow
      {
         return _SafeStr_6647;
      }
      
      private function onFocus(param1:_SafeCls_5966) : void
      {
         if(!_includeInfo)
         {
            return;
         }
         _SafeStr_6647.text = "";
         _includeInfo = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_6647 = "_-zz"
 * @identifier _SafeStr_9021 = "_-tl"
 */
