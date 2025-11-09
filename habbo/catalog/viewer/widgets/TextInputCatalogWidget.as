package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.TextInputEvent;
   
   public class TextInputCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _SafeStr_8668:ITextFieldWindow;
      
      public function TextInputCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_8668 = _window.findChildByName("input_text") as ITextFieldWindow;
         if(_SafeStr_8668 != null)
         {
            _SafeStr_8668.addEventListener("WKE_KEY_UP",onKey);
         }
         return true;
      }
      
      private function onKey(param1:WindowKeyboardEvent) : void
      {
         if(_SafeStr_8668 == null)
         {
            return;
         }
         events.dispatchEvent(new TextInputEvent(_SafeStr_8668.text));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_8668 = "_-Zc"
 */
