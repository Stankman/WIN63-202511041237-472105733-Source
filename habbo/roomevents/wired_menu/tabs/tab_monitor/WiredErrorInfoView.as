package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_218._SafeCls_2032;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class WiredErrorInfoView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2452:WiredMenuController;
      
      private var _windowManager:_SafeCls_4295;
      
      public function WiredErrorInfoView(param1:WiredMenuController)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param1.windowManager;
         _window = _windowManager.buildFromXML(XML(param1.assets.getAssetByName("error_info_view_xml").content),1) as _SafeCls_5986;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
      }
      
      public function initialize(param1:_SafeCls_2032) : void
      {
         errorName.text = param1.errorName;
         typeIcon.assetUri = "icon_wired_" + param1.category.toLowerCase() + "_png";
         errorText.text = _SafeStr_2452.localizationManager.getLocalization("wiredmenu.error_info." + param1.errorId);
         _window.height = contentsContainer.height + 48;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         _window.x = Math.max(_window.x,0);
         _window.y = Math.max(_window.y,0);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.activate();
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hide();
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_2452 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get errorName() : ITextWindow
      {
         return _window.findChildByName("error_name") as ITextWindow;
      }
      
      private function get errorText() : ITextWindow
      {
         return _window.findChildByName("error_text") as ITextWindow;
      }
      
      private function get contentsContainer() : _SafeCls_5986
      {
         return _window.findChildByName("contents") as _SafeCls_5986;
      }
      
      private function get typeIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("type_icon") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2032 = "_-X1e"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2452 = "_-D2J"
 */
