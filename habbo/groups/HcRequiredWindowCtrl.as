package com.sulake.habbo.groups
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class HcRequiredWindowCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_6138;
      
      public function HcRequiredWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      public function show(param1:Boolean) : void
      {
         prepareWindow();
         _window.findChildByName("info_txt").caption = param1 ? "${group.hcrequired.info.manage}" : "${group.hcrequired.info.join}";
         _window.visible = true;
         _window.activate();
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_2590.getXmlWindow("club_required"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("cancel_link_region").procedure = onClose;
         _window.findChildByName("join_button").procedure = onOpenCatalog;
         _window.findChildByName("more_info_link_region").procedure = onOpenCatalog;
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function onOpenCatalog(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2590.openVipPurchase("HcRequiredWindowCtrl");
            close();
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2590 = "_-H1t"
 */
