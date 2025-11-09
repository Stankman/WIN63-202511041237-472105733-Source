package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class PopupCtrl
   {
      
      private var _navigator:HabboNavigator;
      
      private var _xmlFileName:String;
      
      private var _SafeStr_9800:int;
      
      private var _SafeStr_9700:int;
      
      private var _SafeStr_7173:Timer = new Timer(500,1);
      
      private var _hideTimer:Timer = new Timer(100,1);
      
      private var _popup:_SafeCls_5986;
      
      public function PopupCtrl(param1:HabboNavigator, param2:int, param3:int, param4:String)
      {
         super();
         _navigator = param1;
         _xmlFileName = param4;
         _SafeStr_9800 = param2;
         _SafeStr_9700 = param3;
         _SafeStr_7173.addEventListener("timer",onDisplayTimer);
         _hideTimer.addEventListener("timer",onHideTimer);
      }
      
      public function get navigator() : HabboNavigator
      {
         return _navigator;
      }
      
      public function dispose() : void
      {
         _navigator = null;
         if(_SafeStr_7173)
         {
            _SafeStr_7173.removeEventListener("timer",onDisplayTimer);
            _SafeStr_7173.reset();
            _SafeStr_7173 = null;
         }
         if(_hideTimer)
         {
            _hideTimer.removeEventListener("timer",onHideTimer);
            _hideTimer.reset();
            _hideTimer = null;
         }
      }
      
      public function showPopup(param1:_SafeCls_5959) : void
      {
         if(_popup == null)
         {
            _popup = _SafeCls_5986(_navigator.getXmlWindow(_xmlFileName));
            _popup.visible = false;
            _popup.setParamFlag(1,true);
            _popup.procedure = onPopup;
         }
         Util.hideChildren(_popup);
         refreshContent(_popup);
         _popup.height = Util.getLowestPoint(_popup) + 5;
         var _loc2_:Point = new Point();
         param1.getGlobalPosition(_loc2_);
         _popup.x = _loc2_.x + _SafeStr_9800 + param1.width;
         _popup.y = _loc2_.y - _popup.height * 0.5 + param1.height * 0.5;
         var _loc3_:Point = new Point();
         _popup.getGlobalPosition(_loc3_);
         if(_loc3_.x + _popup.width > _popup.desktop.width)
         {
            _popup.x = -_popup.width + _loc2_.x + _SafeStr_9700;
            refreshPopupArrows(_popup,false);
         }
         else
         {
            refreshPopupArrows(_popup,true);
         }
         if(!_popup.visible)
         {
            _SafeStr_7173.reset();
            _SafeStr_7173.start();
         }
         _hideTimer.reset();
         _popup.activate();
      }
      
      public function closePopup() : void
      {
         _hideTimer.reset();
         _SafeStr_7173.reset();
         _hideTimer.start();
      }
      
      private function refreshPopupArrows(param1:_SafeCls_5986, param2:Boolean) : void
      {
         refreshPopupArrow(param1,true,param2);
         refreshPopupArrow(param1,false,!param2);
      }
      
      private function refreshPopupArrow(param1:_SafeCls_5986, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:String = "popup_arrow_" + (param2 ? "left" : "right");
         var _loc5_:_SafeCls_6139 = _SafeCls_6139(param1.findChildByName(_loc4_));
         if(!param3)
         {
            if(_loc5_ != null)
            {
               _loc5_.visible = false;
            }
         }
         else
         {
            if(_loc5_ == null)
            {
               _loc5_ = _navigator.getButton(_loc4_,_loc4_,null);
               _loc5_.setParamFlag(16,false);
               param1.addChild(_loc5_);
            }
            _loc5_.visible = true;
            _loc5_.y = param1.height * 0.5 - _loc5_.height * 0.5;
            _loc5_.x = param2 ? 1 - _loc5_.width : param1.width - 1;
         }
      }
      
      private function onDisplayTimer(param1:TimerEvent) : void
      {
         this._popup.visible = true;
         this._popup.activate();
      }
      
      private function onHideTimer(param1:TimerEvent) : void
      {
         if(_popup != null)
         {
            _popup.visible = false;
         }
      }
      
      public function hideInstantly() : void
      {
         if(_popup != null)
         {
            _popup.visible = false;
         }
         this._SafeStr_7173.reset();
         this._hideTimer.reset();
      }
      
      public function get visible() : Boolean
      {
         return this._popup != null && Boolean(this._popup.visible);
      }
      
      public function refreshContent(param1:_SafeCls_5986) : void
      {
      }
      
      private function onPopup(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1 as WindowMouseEvent == null)
         {
            return;
         }
         if(param1.type == "WME_OVER")
         {
            this._hideTimer.reset();
         }
         else if(param1.type == "WME_OUT")
         {
            if(!Util.containsMouse(_popup))
            {
               this.closePopup();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_7173 = "_-Du"
 * @identifier _SafeStr_9700 = "_-61i"
 * @identifier _SafeStr_9800 = "_-N1j"
 */
