package com.sulake.habbo.toolbar.extensions.settings
{
   import _SafePkg_207._SafeCls_1051;
   import _SafePkg_207._SafeCls_709;
   import _SafePkg_285._SafeCls_887;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.toolbar.HabboToolbar;
   
   public class OtherSettingsView
   {
      
      private var _window:_SafeCls_5986;
      
      private var _toolbar:HabboToolbar;
      
      public function OtherSettingsView(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
      }
      
      private function createWindow() : void
      {
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("me_menu_other_settings_xml") as XmlAsset;
         _window = _toolbar.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_5986;
         _window.procedure = onButtonClicked;
         if(_toolbar.getBoolean("chat.disable_old_chat"))
         {
            _window.findChildByName("prefer_old_chat").visible = false;
         }
         _SafeCls_6016(_window.findChildByName("prefer_old_chat_checkbox")).isSelected = _toolbar.freeFlowChat.isDisabledInPreferences;
         _SafeCls_6016(_window.findChildByName("ignore_room_invites_checkbox")).isSelected = _toolbar.messenger.getRoomInvitesIgnored();
         _SafeCls_6016(_window.findChildByName("disable_wired_whisper_checkbox")).isSelected = _toolbar.roomEvents.wiredWhisperDisabled;
         _window.findChildByName("disable_room_camera_follow").visible = _toolbar.getBoolean("room.camera.follow_user");
         if(_toolbar.getBoolean("room.camera.follow_user"))
         {
            _SafeCls_6016(_window.findChildByName("disable_room_camera_follow_checkbox")).isSelected = _toolbar.sessionDataManager.isRoomCameraFollowDisabled;
         }
         var _loc1_:Boolean = _toolbar.getBoolean("sms.identity.verification.enabled");
         var _loc5_:* = _toolbar.getInteger("phone.verification.status",0) == 2;
         var _loc2_:* = _toolbar.getInteger("phone.collection.status",0) == 2;
         var _loc6_:Boolean = _toolbar.getBoolean("sms.identity.verification.button.enabled");
         var _loc4_:* = _toolbar.getInteger("phone.collection.status",0) == 0;
         var _loc7_:Boolean = _loc1_ && !_loc5_ && (_loc2_ || _loc6_ && _loc4_);
         _window.findChildByName("btn_reset_phone_number_collection").visible = _loc7_;
      }
      
      private function onButtonClicked(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:String = param2.name;
         switch(_loc3_)
         {
            case "back_btn":
               dispose();
               break;
            case "prefer_old_chat_checkbox":
               _toolbar.freeFlowChat.isDisabledInPreferences = _SafeCls_6016(_window.findChildByName("prefer_old_chat_checkbox")).isSelected;
               if(!_toolbar.freeFlowChat.isDisabledInPreferences)
               {
                  if(_toolbar.roomUI.chatContainer != null && _toolbar.freeFlowChat.displayObject != null)
                  {
                     _toolbar.roomUI.chatContainer.setDisplayObject(_toolbar.freeFlowChat.displayObject);
                  }
                  break;
               }
               _toolbar.freeFlowChat.clear();
               break;
            case "ignore_room_invites_checkbox":
               _toolbar.messenger.setRoomInvitesIgnored(_SafeCls_6016(_window.findChildByName("ignore_room_invites_checkbox")).isSelected);
               _toolbar.connection.send(new _SafeCls_1051(_toolbar.messenger.getRoomInvitesIgnored()));
               break;
            case "disable_wired_whisper_checkbox":
               var _loc5_:Boolean = Boolean(_SafeCls_6016(_window.findChildByName("disable_wired_whisper_checkbox")).isSelected);
               _toolbar.roomEvents.wiredWhisperDisabled = false;
               break;
            case "disable_room_camera_follow_checkbox":
               var _loc4_:Boolean = Boolean(_SafeCls_6016(_window.findChildByName("disable_room_camera_follow_checkbox")).isSelected);
               _toolbar.connection.send(new _SafeCls_709(false));
               _toolbar.sessionDataManager.setRoomCameraFollowDisabled(false);
               break;
            case "btn_reset_phone_number_collection":
               _window.findChildByName("btn_reset_phone_number_collection").visible = false;
               _toolbar.connection.send(new _SafeCls_887());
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
 * @identifier _SafeCls_709 = "_-nK"
 * @identifier _SafeCls_887 = "_-Bl"
 * @identifier _SafeCls_1051 = "_-I2F"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafePkg_207 = "_-Gy"
 * @identifier _SafePkg_285 = "_-VQ"
 */
