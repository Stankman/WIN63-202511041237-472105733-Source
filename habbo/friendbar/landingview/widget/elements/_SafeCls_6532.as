package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_477._SafeCls_705;
   import _SafePkg_477._SafeCls_1998;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_990;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6532 extends _SafeCls_6529
   {
      
      public function _SafeCls_6532()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_705(onCommunityGoalProgress));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_990());
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_705) : void
      {
         var _loc2_:_SafeCls_1998 = param1.getParser().data;
         setTimer(_loc2_.hasGoalExpired ? 0 : _loc2_.timeRemainingInSeconds);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_705 = "_-O1T"
 * @identifier _SafeCls_990 = "_-319"
 * @identifier _SafeCls_1998 = "_-y1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6529 = "_-J12"
 * @identifier _SafeCls_6532 = "_-wr"
 * @identifier _SafePkg_477 = "_-U1I"
 */
