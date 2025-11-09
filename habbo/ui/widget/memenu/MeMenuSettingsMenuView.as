package com.sulake.habbo.ui.widget.memenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.external.ExternalInterface;
   
   public class MeMenuSettingsMenuView implements IMeMenuView
   {
      
      private var _SafeStr_6541:MeMenuWidget;
      
      private var _window:_SafeCls_5986;
      
      public function MeMenuSettingsMenuView()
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
         _SafeStr_6541 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("memenu_settings_menu") as XmlAsset;
         if(_loc2_)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct settings window from XML!");
         }
         _window.name = param1;
         _window.procedure = eventHandler;
         if(!ExternalInterface.available || _SafeStr_6541.config.getProperty("has.identity") != "1")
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
               _SafeStr_6541.hide();
               break;
            case "sound_settings":
               _SafeStr_6541.changeView("me_menu_sound_settings");
               break;
            case "chat_settings":
               _SafeStr_6541.changeView("me_menu_chat_settings");
               break;
            case "back":
               _SafeStr_6541.changeView("me_menu_top_view");
         }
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
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
