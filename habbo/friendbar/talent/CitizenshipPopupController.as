package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_459._SafeCls_1225;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CitizenshipPopupController implements _SafeCls_47
   {
      
      private var _habboTalent:HabboTalent;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8490:_SafeCls_674;
      
      private var _SafeStr_9862:Boolean;
      
      public function CitizenshipPopupController(param1:HabboTalent)
      {
         super();
         _habboTalent = param1;
         _SafeStr_8490 = new _SafeCls_674(onRoomEnter);
         _habboTalent.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8490);
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         var _loc2_:Timer = null;
         if(_habboTalent.newIdentity && !_SafeStr_9862 && _habboTalent.getBoolean("new.user.citizenship.popup.enabled"))
         {
            _loc2_ = new Timer(10000,1);
            _loc2_.addEventListener("timer",onCitizenshipPopup);
            _loc2_.start();
         }
      }
      
      private function onCitizenshipPopup(param1:TimerEvent) : void
      {
         removeRoomEnterListener();
         show();
         _SafeStr_9862 = true;
      }
      
      private function removeRoomEnterListener() : void
      {
         if(_habboTalent != null && !_habboTalent.disposed)
         {
            _habboTalent.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8490);
         }
         _SafeStr_8490 = null;
      }
      
      public function show() : void
      {
         hide();
         _SafeStr_6834 = _habboTalent.getModalXmlWindow("citizenship_welcome");
         _SafeStr_6834.rootWindow.procedure = onWindowEvent;
         _SafeCls_5986(_SafeStr_6834.rootWindow).findChildByName("header_button_close").visible = false;
      }
      
      private function hide() : void
      {
         if(_SafeStr_6834 != null && !_SafeStr_6834.disposed)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            hide();
            removeRoomEnterListener();
            _habboTalent = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_SafeStr_6834 == null || Boolean(_SafeStr_6834.disposed) || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "postpone_citizenship":
               hide();
               break;
            case "show_citizenship":
               hide();
               _habboTalent.tracking.trackTalentTrackOpen("citizenship","citizenshippopup");
               _habboTalent.send(new _SafeCls_1225("citizenship"));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_1225 = "_-y13"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_8490 = "_-k1s"
 * @identifier _SafeStr_9862 = "_-Rh"
 */
