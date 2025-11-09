package com.sulake.habbo.catalog.club
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   
   public class VipBenefitsWindow implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_5986;
      
      public function VipBenefitsWindow(param1:HabboCatalog)
      {
         super();
         _window = param1.utils.createWindow("vip_benefits") as _SafeCls_5986;
         _window.findChildByName("header_button_close").addEventListener("WME_CLICK",onClose);
         _window.center();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window != null)
            {
               _window.dispose();
               _window = null;
            }
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
