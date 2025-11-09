package com.sulake.habbo.toolbar.extensions
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.extensions.settings.OtherSettingsView;
   import com.sulake.habbo.toolbar.extensions.settings.SoundSettingsView;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class SettingsExtension implements _SafeCls_47
   {
      
      private static const SPACING:int = 3;
      
      private static const PADDING:int = 7;
      
      private var _toolbar:HabboToolbar;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6556:Vector.<_SafeCls_5959> = new Vector.<_SafeCls_5959>();
      
      private var _disposed:Boolean = false;
      
      public function SettingsExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _window = _toolbar.windowManager.buildFromXML(param1.assets.getAssetByName("settings_xml").content as XML) as _SafeCls_5986;
         _window.procedure = windowProcedure;
         addButton("avatar_settings",_toolbar.localization.getLocalization("widget.memenu.settings.character","Avatar settings"));
         addButton("privacy",_toolbar.localization.getLocalization("title.privacy.settings","Privacy settings"));
         addButton("sound",_toolbar.localization.getLocalization("widget.memenu.settings.audio","Sound settings"));
         addButton("chat",_toolbar.localization.getLocalization("widget.memenu.settings.other","Other settings"));
         param1.extensionView.attachExtension("settings",_window,1);
         _window.visible = false;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _toolbar = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function addButton(param1:String, param2:String) : void
      {
         var _loc3_:_SafeCls_5986 = _toolbar.windowManager.buildFromXML(_toolbar.assets.getAssetByName("setting_category_xml").content as XML) as _SafeCls_5986;
         _window.addChild(_loc3_);
         _loc3_.findChildByName("button_label").caption = param2;
         if(_SafeStr_6556.length > 0)
         {
            _loc3_.y = _SafeStr_6556[_SafeStr_6556.length - 1].bottom + 3;
         }
         else
         {
            _loc3_.y = 7;
         }
         _loc3_.x = 7;
         _loc3_.name = param1;
         _loc3_.procedure = windowProcedure;
         _SafeStr_6556.push(_loc3_);
         _window.height = _SafeStr_6556[_SafeStr_6556.length - 1].bottom + 7;
      }
      
      private function openSoundSettingsWindow() : void
      {
         var _loc2_:SoundSettingsView = new SoundSettingsView(_toolbar);
         var _loc1_:_SafeCls_5986 = _toolbar.windowManager.getDesktop(1);
         _loc1_.addChild(_loc2_.window);
         _loc2_.window.x = _loc1_.width - _loc2_.window.width - 200;
      }
      
      private function openChatSettingsWindow() : void
      {
         var _loc2_:OtherSettingsView = new OtherSettingsView(_toolbar);
         var _loc1_:_SafeCls_5986 = _toolbar.windowManager.getDesktop(1);
         _loc1_.addChild(_loc2_.window);
         _loc2_.window.x = _loc1_.width - _loc2_.window.width - 200;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "avatar_settings":
               HabboWebTools.openAvatars();
               _toolbar.toggleSettingVisibility();
               break;
            case "privacy":
               HabboWebTools.openPrivacy();
               _toolbar.toggleSettingVisibility();
               break;
            case "sound":
               openSoundSettingsWindow();
               _toolbar.toggleSettingVisibility();
               break;
            case "chat":
               openChatSettingsWindow();
               _toolbar.toggleSettingVisibility();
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
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6556 = "_-O23"
 */
