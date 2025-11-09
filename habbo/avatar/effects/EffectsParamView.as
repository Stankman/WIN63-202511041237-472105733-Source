package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_6231;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class EffectsParamView implements _SafeCls_47
   {
      
      private var _SafeStr_6558:EffectsModel;
      
      private var _container:_SafeCls_5986;
      
      private var _catalogPageName:String;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7528:Timer;
      
      private var _SafeStr_8891:int = 0;
      
      private var _SafeStr_8658:_SafeCls_6231 = null;
      
      public function EffectsParamView(param1:EffectsModel, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_6558 = param1;
         _windowManager = param2;
         _container = param1.controller.view.effectsParamViewContainer;
         _catalogPageName = param1.controller.manager.getProperty("avatareditor.effects.buy.button.catalog.page.name");
         _SafeStr_7528 = new Timer(1000);
         _SafeStr_7528.addEventListener("timer",onSecondsTimer);
         _container.findChildByName("get_more_button").addEventListener("WME_CLICK",onBuyButtonClick);
         updateView(null);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7528)
         {
            _SafeStr_7528.stop();
            _SafeStr_7528.removeEventListener("timer",onSecondsTimer);
            _SafeStr_7528 = null;
         }
         _windowManager = null;
         _SafeStr_6558 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6558 == null;
      }
      
      public function updateView(param1:_SafeCls_6231) : void
      {
         _SafeStr_8658 = param1;
         _container.visible = true;
         if(param1 == null)
         {
            _container.findChildByName("time_left_bg").visible = false;
            _container.findChildByName("save_to_activate").visible = false;
            _container.findChildByName("effect_name").visible = false;
         }
         else
         {
            _container.findChildByName("effect_name").visible = true;
            if(!param1.isActive && !param1.isPermanent)
            {
               _container.findChildByName("time_left_bg").visible = false;
               _container.findChildByName("save_to_activate").visible = true;
               _SafeStr_7528.stop();
            }
            else
            {
               _SafeStr_8891 = param1.secondsLeft;
               setSecondsLeft(param1.secondsLeft,param1.duration,param1.isPermanent);
               _container.findChildByName("time_left_bg").visible = true;
               _container.findChildByName("save_to_activate").visible = false;
               _SafeStr_7528.start();
            }
            _container.findChildByName("effect_name").caption = "${fx_" + param1.type + "}";
         }
      }
      
      private function setSecondsLeft(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc17_:String = null;
         var _loc16_:int = 0;
         var _loc18_:* = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:String = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc5_:_SafeCls_5986 = _container.findChildByName("time_left_bg") as _SafeCls_5986;
         var _loc12_:_SafeCls_6139 = _SafeCls_6139(_loc5_.findChildByName("progress_bar_bitmap"));
         var _loc6_:BitmapData = new BitmapData(_loc12_.width,_loc12_.height,false,0);
         var _loc4_:int = param3 ? param2 : param1;
         var _loc8_:Rectangle = new Rectangle(0,0,int(_loc6_.width * (_loc4_ / param2)),_loc6_.height);
         _loc6_.fillRect(_loc8_,2146080);
         _loc12_.bitmap = _loc6_;
         var _loc11_:ITextWindow = ITextWindow(_loc5_.findChildByName("effect_time_left"));
         if(param3)
         {
            _loc11_.caption = "${avatareditor.effects.active.permanent}";
            _loc17_ = _loc11_.text;
         }
         else if(param1 > 86400)
         {
            _loc11_.caption = "${avatareditor.effects.active.daysleft}";
            _loc17_ = _loc11_.text;
            _loc16_ = Math.floor(param1 / 86400);
            _loc17_ = _loc17_.replace("%days_left%",_loc16_);
         }
         else
         {
            _loc11_.caption = "${avatareditor.effects.active.timeleft}";
            _loc17_ = _loc11_.text;
            _loc18_ = param1;
            _loc7_ = Math.floor(_loc18_ / 3600);
            _loc9_ = Math.floor(_loc18_ / 60) % 60;
            _loc13_ = _loc18_ % 60;
            _loc10_ = _loc7_ < 10 ? "0" : "";
            _loc14_ = _loc9_ < 10 ? "0" : "";
            _loc15_ = _loc13_ < 10 ? "0" : "";
            if(_loc7_ > 0)
            {
               _loc17_ = _loc17_.replace("%time_left%",_loc10_ + _loc7_ + ":" + _loc14_ + _loc9_ + ":" + _loc15_ + _loc13_);
            }
            else
            {
               _loc17_ = _loc17_.replace("%time_left%",_loc14_ + _loc9_ + ":" + _loc15_ + _loc13_);
            }
         }
         _loc11_.text = _loc17_;
      }
      
      private function onBuyButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_6558.controller.manager.catalog.openCatalogPage(_catalogPageName);
      }
      
      private function onSecondsTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_8658 != null && _SafeStr_8658.isActive)
         {
            setSecondsLeft(_SafeStr_8891--,_SafeStr_8658.duration,_SafeStr_8658.isPermanent);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6231 = "_-c1u"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7528 = "_-H2h"
 * @identifier _SafeStr_8658 = "_-616"
 * @identifier _SafeStr_8891 = "_-x13"
 */
