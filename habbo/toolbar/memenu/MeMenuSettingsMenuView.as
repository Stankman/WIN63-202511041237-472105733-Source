package com.sulake.habbo.toolbar.memenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.toolbar.ToolbarView;
   import com.sulake.habbo.toolbar.memenu.chatsettings.MeMenuChatSettingsView;
   import com.sulake.habbo.toolbar.memenu.soundsettings.MeMenuSoundSettingsView;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.external.ExternalInterface;
   
   public class MeMenuSettingsMenuView
   {
      
      private var _SafeStr_6541:MeMenuController;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6638:ToolbarView;
      
      private var _SafeStr_8239:MeMenuSoundSettingsView;
      
      private var _SafeStr_8129:MeMenuChatSettingsView;
      
      public function MeMenuSettingsMenuView()
      {
         super();
      }
      
      public function init(param1:MeMenuController, param2:ToolbarView) : void
      {
         _SafeStr_6638 = param2;
         _SafeStr_6541 = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8239 != null)
         {
            _SafeStr_8239.dispose();
            _SafeStr_8239 = null;
         }
         if(_SafeStr_8129 != null)
         {
            _SafeStr_8129.dispose();
            _SafeStr_8129 = null;
         }
         _SafeStr_6541 = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function createWindow() : void
      {
         var _loc1_:XmlAsset = _SafeStr_6541.toolbar.assets.getAssetByName("me_menu_settings_menu_xml") as XmlAsset;
         if(_loc1_)
         {
            _window = _SafeStr_6541.toolbar.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct settings window from XML!");
         }
         _window.procedure = eventHandler;
         _window.x = _SafeStr_6638.window.width + 10;
         _window.y = _SafeStr_6638.window.bottom - _window.height;
         if(!ExternalInterface.available || _SafeStr_6541.toolbar.getProperty("has.identity") != "1")
         {
            _window.findChildByName("character_settings").disable();
         }
         else
         {
            _window.findChildByName("identity_text").visible = false;
         }
         _window.findChildByName("chat_settings").visible = true;
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "character_settings":
               HabboWebTools.openAvatars();
               break;
            case "sound_settings":
               _SafeStr_8239 = new MeMenuSoundSettingsView();
               _SafeStr_8239.init(this,_SafeStr_6638);
               _window.visible = false;
               break;
            case "chat_settings":
               _SafeStr_8129 = new MeMenuChatSettingsView();
               _SafeStr_8129.init(this,_SafeStr_6638);
               break;
            case "back":
               _SafeStr_6541.window.visible = true;
               dispose();
         }
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
      }
      
      public function get widget() : MeMenuController
      {
         return _SafeStr_6541;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6638 = "_-b1A"
 * @identifier _SafeStr_8129 = "_-4t"
 * @identifier _SafeStr_8239 = "_-e1A"
 */
