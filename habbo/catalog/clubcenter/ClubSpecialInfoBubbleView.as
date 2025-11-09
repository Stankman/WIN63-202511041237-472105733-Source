package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_162._SafeCls_2065;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class ClubSpecialInfoBubbleView
   {
      
      private static const MARGIN:int = 8;
      
      private var _SafeStr_2158:_SafeCls_2065;
      
      private var _SafeStr_2452:HabboClubCenter;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7835:Timer;
      
      public function ClubSpecialInfoBubbleView(param1:HabboClubCenter, param2:_SafeCls_4295, param3:_SafeCls_2065, param4:_SafeCls_5959)
      {
         super();
         _SafeStr_2158 = param3;
         _SafeStr_2452 = param1;
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("club_center_special_info_xml").content)) as _SafeCls_5986;
         if(!_window)
         {
            return;
         }
         _window.procedure = onInput;
         positionWindow(param4);
         setElementText("info_creditsspent",getLocalization("hccenter.breakdown.creditsspent").replace("%credits%",_SafeStr_2158.totalCreditsSpent));
         var _loc6_:int = _SafeStr_2158.kickbackPercentage * 100;
         setElementText("info_factor",getLocalization("hccenter.breakdown.paydayfactor").replace("%percent%",_loc6_).replace("%multiplier%",_SafeStr_2158.kickbackPercentage));
         _loc6_ = _SafeStr_2158.kickbackPercentage * 100;
         var _loc5_:String = _SafeStr_2452.localization.getLocalization("hccenter.breakdown.paydayfactor.percent");
         if(_loc5_ && _loc5_.length > 0)
         {
            _loc5_ = _loc5_.replace("%percent%",_loc6_).replace("%multiplier%",_SafeStr_2158.kickbackPercentage);
         }
         else
         {
            _loc5_ = getLocalization("hccenter.breakdown.paydayfactor").replace("%percent%",_SafeStr_2158.kickbackPercentage);
         }
         setElementText("info_factor",_loc5_);
         setElementText("info_streakbonus",getLocalization("hccenter.breakdown.streakbonus").replace("%credits%",_SafeStr_2158.creditRewardForStreakBonus));
         var _loc8_:Number = int((_SafeStr_2158.kickbackPercentage * _SafeStr_2158.totalCreditsSpent + _SafeStr_2158.creditRewardForStreakBonus) * 100) / 100;
         var _loc7_:int = (_SafeStr_2158.creditRewardForMonthlySpent + _SafeStr_2158.creditRewardForStreakBonus) * 100 / 100;
         setElementText("info_total",getLocalization("hccenter.breakdown.total").replace("%credits%",_loc7_).replace("%actual%",_loc8_));
         _window.activate();
         _SafeStr_7835 = new Timer(80,1);
         _SafeStr_7835.addEventListener("timer",onTimerEvent);
         _SafeStr_7835.start();
         if(_SafeStr_2452.stage)
         {
            _SafeStr_2452.stage.addEventListener("click",onStageClick);
         }
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         _SafeStr_7835.stop();
         _SafeStr_7835.removeEventListener("timer",onTimerEvent);
         _SafeStr_7835 = null;
         _window.activate();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2452 && _SafeStr_2452.stage)
         {
            _SafeStr_2452.stage.removeEventListener("click",onStageClick);
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2452 = null;
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_DOWN" || !_SafeStr_2452)
         {
            return;
         }
         param1.stopImmediatePropagation();
         var _loc3_:* = param2.name;
         if("special_infolink" === _loc3_)
         {
            _SafeStr_2452.openPaydayHelpPage();
         }
         _SafeStr_2452.removeBreakdown();
      }
      
      private function onStageClick(param1:MouseEvent) : void
      {
         if(_SafeStr_2452)
         {
            _SafeStr_2452.removeBreakdown();
         }
      }
      
      private function positionWindow(param1:_SafeCls_5959) : void
      {
         if(!param1 || !_window || !_SafeStr_2452 || !_SafeStr_2452.stage)
         {
            return;
         }
         var _loc2_:Point = new Point();
         param1.getGlobalPosition(_loc2_);
         if(_SafeStr_2452.stage.stageWidth < _loc2_.x + param1.width + _window.width + 8 && _loc2_.x > _window.width + 8)
         {
            (_window as _SafeCls_6225).direction = "right";
            _loc2_.x -= _window.width + 8;
         }
         else
         {
            _loc2_.x += param1.width + 8;
         }
         _loc2_.y += param1.height * 0.5 - _window.height * 0.5;
         _window.position = _loc2_;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc3_:ITextWindow = _window.findChildByName(param1) as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = param2;
         }
      }
      
      private function getLocalization(param1:String) : String
      {
         if(!_SafeStr_2452 || !_SafeStr_2452.localization)
         {
            return "";
         }
         return _SafeStr_2452.localization.getLocalization(param1,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2065 = "_-qK"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7835 = "_-I1x"
 */
