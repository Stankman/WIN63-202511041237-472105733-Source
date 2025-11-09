package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_477._SafeCls_705;
   import _SafePkg_477._SafeCls_1998;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_990;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.ILayoutNameProvider;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6503;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6506;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import com.sulake.habbo.window.widgets.IRunningNumberWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class _SafeCls_6526 implements IElementHandler, _SafeCls_47, _SafeCls_6506, ILayoutNameProvider, _SafeCls_6503
   {
      
      private var _landingView:HabboLandingView;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9206:Boolean;
      
      private var _SafeStr_7522:Timer;
      
      private var _SafeStr_8825:Boolean;
      
      public function _SafeCls_6526()
      {
         super();
      }
      
      public function dispose() : void
      {
         if(_landingView)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(new _SafeCls_705(onCommunityGoalProgress));
            _landingView = null;
         }
         if(_SafeStr_7522)
         {
            _SafeStr_7522.stop();
            _SafeStr_7522.removeEventListener("timer",onPollTimer);
            _SafeStr_7522 = null;
         }
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         _window = _SafeCls_5986(param2);
         var _loc7_:int = int(param3[1]);
         var _loc6_:int = int(param3[2]);
         var _loc8_:int = int(param3[3]);
         _SafeStr_9206 = param3[4] == "true";
         var _loc5_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("running_number_widget"));
         var _loc9_:IRunningNumberWidget = IRunningNumberWidget(_loc5_.widget);
         _loc9_.digits = _loc7_;
         _loc9_.updateFrequency = _loc6_;
         if(_SafeStr_9206)
         {
            _window.x = int(param3[5]);
            _window.y = int(param3[6]);
         }
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_705(onCommunityGoalProgress));
         _SafeStr_7522 = new Timer(_loc8_);
         _SafeStr_7522.addEventListener("timer",onPollTimer);
      }
      
      public function disable() : void
      {
         _SafeStr_7522.stop();
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_990());
         _SafeStr_8825 = false;
         _SafeStr_7522.start();
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return _SafeStr_9206;
      }
      
      public function get layoutName() : String
      {
         return "element_community_goal_score";
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_705) : void
      {
         var _loc4_:_SafeCls_1998 = null;
         var _loc2_:_SafeCls_6062 = null;
         var _loc3_:IRunningNumberWidget = null;
         if(_landingView)
         {
            _loc4_ = param1.getParser().data;
            _loc2_ = _SafeCls_6062(_window.findChildByName("running_number_widget"));
            _loc3_ = IRunningNumberWidget(_loc2_.widget);
            if(_SafeStr_8825)
            {
               _loc3_.number = _loc4_.communityTotalScore;
            }
            else
            {
               _loc3_.initialNumber = _loc4_.communityTotalScore;
               _SafeStr_8825 = true;
            }
         }
      }
      
      private function onPollTimer(param1:TimerEvent) : void
      {
         _landingView.send(new _SafeCls_990());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_705 = "_-O1T"
 * @identifier _SafeCls_990 = "_-319"
 * @identifier _SafeCls_1998 = "_-y1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6503 = "_-A1y"
 * @identifier _SafeCls_6506 = "_-D19"
 * @identifier _SafeCls_6526 = "_-516"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_7522 = "_-62Z"
 * @identifier _SafeStr_8825 = "_-p1p"
 * @identifier _SafeStr_9206 = "_-c3"
 */
