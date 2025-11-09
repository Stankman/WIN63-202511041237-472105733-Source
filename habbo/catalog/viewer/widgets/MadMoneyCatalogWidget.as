package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   
   public class MadMoneyCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _SafeStr_8284:_SafeCls_5973;
      
      public function MadMoneyCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_8284 != null)
         {
            _SafeStr_8284.removeEventListener("WME_CLICK",eventProc);
            _SafeStr_8284 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_8284 = _window.findChildByName("ctlg_madmoney_button") as _SafeCls_5973;
         if(_SafeStr_8284 != null)
         {
         }
         return true;
      }
      
      private function eventProc(param1:WindowMouseEvent) : void
      {
         var event:WindowMouseEvent = param1;
         page.viewer.catalog.windowManager.alert("TODO","Fix in MadMoneyCatalogWidget.as",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         });
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_8284 = "_-A19"
 */
