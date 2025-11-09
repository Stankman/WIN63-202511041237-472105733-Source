package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_477._SafeCls_1031;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1236;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_307;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class ConcurrentUsersInfoElementHandler implements IElementHandler, _SafeCls_47
   {
      
      private static const STATE_DISABLED:int = 0;
      
      private static const STATE_ACTIVE:int = 1;
      
      private static const STATE_REDEEM:int = 2;
      
      private static const STATE_REWARDED:int = 3;
      
      private static const UPDATE_INTERVAL_MS:int = 5000;
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_6541:GenericWidget;
      
      private var _localizationKey:String;
      
      private var _SafeStr_2288:int = -1;
      
      private var _SafeStr_2494:int = -1;
      
      private var _SafeStr_2682:int = -1;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6717:Timer;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function ConcurrentUsersInfoElementHandler()
      {
         super();
         _SafeStr_6717 = new Timer(5000);
         _SafeStr_6717.addEventListener("timer",onUpdateTimer);
      }
      
      private function onUpdateTimer(param1:TimerEvent) : void
      {
         if(_window == null || _window.visible == false || !_landingView.isLandingViewVisible)
         {
            return;
         }
         refresh();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
         _SafeStr_6717 = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         _SafeStr_6541 = param4;
         _landingView = param1;
         _window = param2 as _SafeCls_5986;
         _localizationKey = param3[1];
         _window.findChildByName("users_desc").caption = "${" + _localizationKey + "}";
         var _loc5_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_window.findChildByName("badge_image"));
         var _loc6_:String = param3.length > 2 ? param3[2] : "ConcurrentUsersReward";
         var _loc7_:String = "${image.library.url}album1584/" + _loc6_ + ".png";
         _loc5_.assetUri = _loc7_;
         updateLocalization();
         param2.procedure = onButton;
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1031(onConcurrentUsersGoalProgress));
         _SafeStr_6717.start();
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_1236());
      }
      
      private function updateLocalization() : void
      {
         var _loc4_:String = "landing.view.concurrentusers.caption";
         var _loc3_:String = "landing.view.concurrentusers.bodytext";
         _landingView.windowManager.registerLocalizationParameter(_localizationKey,"userCount",_SafeStr_2494.toString());
         _landingView.windowManager.registerLocalizationParameter(_localizationKey,"userGoal",_SafeStr_2682.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","userCount",_SafeStr_2494.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","userGoal",_SafeStr_2682.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","domain",_landingView.localizationManager.getLocalization("landing.view.hotel.domain","Habbo"));
         switch(_SafeStr_2288)
         {
            case 0:
               _window.findChildByName("state.active").visible = true;
               _window.findChildByName("state.achieved").visible = false;
               break;
            case 1:
               _window.findChildByName("state.active").visible = true;
               _window.findChildByName("state.achieved").visible = false;
               break;
            case 2:
               if(_SafeStr_6717)
               {
                  _SafeStr_6717.stop();
               }
               _loc4_ += ".success";
               _loc3_ += ".success";
               _window.findChildByName("state.active").visible = false;
               _window.findChildByName("state.active").enable();
               _window.findChildByName("state.achieved").visible = true;
               _window.findChildByName("action_button").visible = true;
               break;
            case 3:
               if(_SafeStr_6717)
               {
                  _SafeStr_6717.stop();
               }
               _loc4_ += ".success";
               _loc3_ += ".success";
               _window.findChildByName("state.active").visible = false;
               _window.findChildByName("state.achieved").visible = true;
               _window.findChildByName("action_button").visible = false;
         }
         var _loc1_:_SafeCls_6520 = _SafeStr_6541.getElementByName("bodytext") as _SafeCls_6520;
         if(_loc1_)
         {
            _loc1_.localizationKey = _loc3_;
         }
         var _loc2_:_SafeCls_6520 = _SafeStr_6541.getElementByName("caption") as _SafeCls_6520;
         if(_loc2_)
         {
            _loc2_.localizationKey = _loc4_;
         }
      }
      
      private function onConcurrentUsersGoalProgress(param1:_SafeCls_1031) : void
      {
         _SafeStr_2288 = param1.getParser().state;
         _SafeStr_2494 = param1.getParser().userCount;
         _SafeStr_2682 = param1.getParser().userCountGoal;
         updateLocalization();
      }
      
      private function onButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            onClick();
         }
      }
      
      protected function onClick() : void
      {
         _landingView.send(new _SafeCls_307());
         _landingView.send(new _SafeCls_1236());
         _window.findChildByName("state.active").disable();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_307 = "_-R1H"
 * @identifier _SafeCls_1031 = "_-A1b"
 * @identifier _SafeCls_1236 = "_-Pd"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6520 = "_-hd"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2494 = "_-92E"
 * @identifier _SafeStr_2682 = "_-11k"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6717 = "_-X11"
 */
