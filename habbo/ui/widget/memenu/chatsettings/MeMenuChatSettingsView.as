package com.sulake.habbo.ui.widget.memenu.chatsettings
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.memenu.IMeMenuView;
   import com.sulake.habbo.ui.widget.memenu.MeMenuWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetStoreSettingsMessage;
   
   public class MeMenuChatSettingsView implements IMeMenuView
   {
      
      private var _SafeStr_6541:MeMenuWidget;
      
      private var _window:_SafeCls_5986;
      
      public function MeMenuChatSettingsView()
      {
         super();
      }
      
      public function init(param1:MeMenuWidget, param2:String) : void
      {
         _SafeStr_6541 = param1;
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         var _loc2_:RoomWidgetStoreSettingsMessage = new RoomWidgetStoreSettingsMessage("RWSSM_STORE_CHAT");
         var _loc1_:_SafeCls_6016 = _window.findChildByName("prefer_old_chat_checkbox") as _SafeCls_6016;
         _loc2_.forceOldChat = _loc1_ != null && Boolean(_loc1_.isSelected);
         _SafeStr_6541.messageListener.processWidgetMessage(_loc2_);
         _window.dispose();
         _window = null;
         _SafeStr_6541 = null;
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_5959 = null;
         var _loc3_:XmlAsset = _SafeStr_6541.assets.getAssetByName("memenu_chat_settings") as XmlAsset;
         if(_loc3_)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_5986;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct sound settings window from XML!");
         }
         _window.name = param1;
         _loc4_ = 0;
         _loc2_ = null;
         while(_loc4_ < _window.numChildren)
         {
            _loc2_ = _window.getChildAt(_loc4_);
            _loc2_.addEventListener("WME_CLICK",onButtonClicked);
            _loc4_++;
         }
         _SafeCls_6016(_window.findChildByName("prefer_old_chat_checkbox")).isSelected = _SafeStr_6541.handler.container.freeFlowChat.isDisabledInPreferences;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         var _loc4_:* = _loc3_;
         if("back_btn" === _loc4_)
         {
            _SafeStr_6541.changeView("me_menu_settings_view");
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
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
 */
