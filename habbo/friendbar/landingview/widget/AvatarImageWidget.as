package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_199._SafeCls_467;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.avatar.events.AvatarUpdateEvent;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class AvatarImageWidget implements ILandingViewWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_8099:_SafeCls_6062;
      
      private var _SafeStr_8088:_SafeCls_723;
      
      private var _SafeStr_8240:_SafeCls_467;
      
      public function AvatarImageWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         _SafeStr_8088 = new _SafeCls_723(onUserObject);
         _SafeStr_8240 = new _SafeCls_467(onUserChange);
         _landingView.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8088);
         _landingView.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8240);
         _landingView.avatarEditor.events.addEventListener("AVATAR_FIGURE_UPDATED",onAvatarFigureUpdated);
      }
      
      public function get container() : _SafeCls_5959
      {
         return _SafeStr_8099;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8088 != null)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8088);
            _SafeStr_8088 = null;
         }
         if(_SafeStr_8240 != null)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8240);
            _SafeStr_8240 = null;
         }
         if(_landingView != null)
         {
            _landingView.avatarEditor.events.removeEventListener("AVATAR_FIGURE_UPDATED",onAvatarFigureUpdated);
            _landingView = null;
         }
         _SafeStr_8099 = null;
      }
      
      public function initialize() : void
      {
         _SafeStr_8099 = _SafeCls_6062(_landingView.getXmlWindow("avatar_image"));
      }
      
      public function refresh() : void
      {
         refreshAvatarInfo();
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function onUserObject(param1:_SafeCls_723) : void
      {
         refreshAvatarInfo(param1.getParser().figure);
      }
      
      private function onUserChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_467 = param1 as _SafeCls_467;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.id == -1)
         {
            refreshAvatarInfo(_loc2_.figure);
         }
      }
      
      private function onAvatarFigureUpdated(param1:AvatarUpdateEvent) : void
      {
         refreshAvatarInfo(param1.figure);
      }
      
      private function refreshAvatarInfo(param1:String = null) : void
      {
         var _loc2_:_SafeCls_6167 = null;
         if(!param1 && _landingView.sessionDataManager)
         {
            param1 = _landingView.sessionDataManager.figure;
         }
         if(_SafeStr_8099 != null)
         {
            _loc2_ = _SafeStr_8099.widget as _SafeCls_6167;
            if(_loc2_ != null)
            {
               _loc2_.figure = param1;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_467 = "_-JI"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafeStr_8088 = "_-J1N"
 * @identifier _SafeStr_8099 = "_-Wz"
 * @identifier _SafeStr_8240 = "_-Q1g"
 */
