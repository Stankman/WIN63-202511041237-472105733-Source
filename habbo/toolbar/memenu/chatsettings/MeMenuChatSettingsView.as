package com.sulake.habbo.toolbar.memenu.chatsettings
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.toolbar.ToolbarView;
   import com.sulake.habbo.toolbar.memenu.MeMenuSettingsMenuView;
   
   public class MeMenuChatSettingsView
   {
      
      private var _SafeStr_6541:MeMenuSettingsMenuView;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6638:ToolbarView;
      
      public function MeMenuChatSettingsView()
      {
         super();
      }
      
      public function init(param1:MeMenuSettingsMenuView, param2:ToolbarView) : void
      {
         _SafeStr_6541 = param1;
         _SafeStr_6638 = param2;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:_SafeCls_6016 = _window.findChildByName("prefer_old_chat_checkbox") as _SafeCls_6016;
         _SafeStr_6541.window.visible = true;
         _SafeStr_6541.widget.toolbar.freeFlowChat.isDisabledInPreferences = _loc1_ != null && Boolean(_loc1_.isSelected);
         _window.dispose();
         _window = null;
         _SafeStr_6541 = null;
      }
      
      private function createWindow() : void
      {
         var _loc2_:XmlAsset = _SafeStr_6541.widget.toolbar.assets.getAssetByName("me_menu_chat_settings_xml") as XmlAsset;
         _window = _SafeStr_6541.widget.toolbar.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         _window.x = _SafeStr_6638.window.width + 10;
         _window.y = _SafeStr_6638.window.bottom - _window.height;
         _SafeStr_6541.window.visible = false;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_5959 = null;
         while(0 < _window.numChildren)
         {
            _loc1_ = _window.getChildAt(0);
            null.addEventListener("WME_CLICK",onButtonClicked);
            _loc3_++;
         }
         _SafeCls_6016(_window.findChildByName("prefer_old_chat_checkbox")).isSelected = _SafeStr_6541.widget.toolbar.freeFlowChat.isDisabledInPreferences;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "back_btn":
               dispose();
               break;
            case "prefer_old_chat_checkbox":
               _SafeStr_6541.widget.toolbar.freeFlowChat.isDisabledInPreferences = _SafeCls_6016(_window.findChildByName("prefer_old_chat_checkbox")).isSelected;
               if(!_SafeStr_6541.widget.toolbar.freeFlowChat.isDisabledInPreferences)
               {
                  if(_SafeStr_6541.widget.toolbar.roomUI.chatContainer != null)
                  {
                     _SafeStr_6541.widget.toolbar.roomUI.chatContainer.setDisplayObject(_SafeStr_6541.widget.toolbar.freeFlowChat.displayObject);
                  }
                  break;
               }
               _SafeStr_6541.widget.toolbar.freeFlowChat.clear();
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6638 = "_-b1A"
 */
