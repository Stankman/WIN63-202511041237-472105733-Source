package com.sulake.habbo.ui.widget.effects
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_6146;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class EffectView
   {
      
      private const UPDATE_TIMER_MS:int = 1000;
      
      private var _SafeStr_6541:EffectsWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6683:_SafeCls_6146;
      
      private var _bar:_SafeCls_5959;
      
      private var _maxWidth:Number;
      
      private var _SafeStr_7003:ITextWindow;
      
      private var _SafeStr_6799:Timer;
      
      private var _hilite:_SafeCls_5959;
      
      public function EffectView(param1:EffectsWidget, param2:_SafeCls_6146)
      {
         super();
         _SafeStr_6683 = param2;
         _SafeStr_6541 = param1;
         _SafeStr_6799 = new Timer(1000);
         _SafeStr_6799.addEventListener("timer",onUpdate);
         update();
      }
      
      public function get effect() : _SafeCls_6146
      {
         return _SafeStr_6683;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6799 != null)
         {
            _SafeStr_6799.stop();
            _SafeStr_6799.removeEventListener("timer",onUpdate);
            _SafeStr_6799 = null;
         }
         _SafeStr_6541 = null;
         _SafeStr_6683 = null;
         _bar = null;
         _SafeStr_7003 = null;
         _hilite = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function onUpdate(param1:Event = null) : void
      {
         var _loc2_:Number = NaN;
         if(_bar == null)
         {
            _SafeStr_6799.stop();
            return;
         }
         if(_SafeStr_6683.isActive)
         {
            _loc2_ = _SafeStr_6683.secondsLeft / _SafeStr_6683.duration;
            _bar.width = _loc2_ * _maxWidth;
         }
         else
         {
            _bar.width = 0;
            _SafeStr_6799.stop();
         }
         setTimeLeft();
      }
      
      private function setTimeLeft() : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc6_:String = null;
         if(_SafeStr_7003 == null)
         {
            _SafeStr_7003 = _window.findChildByName("time_left") as ITextWindow;
            if(_SafeStr_7003 == null)
            {
               return;
            }
         }
         if(!_SafeStr_6683.isActive)
         {
            _SafeStr_7003.caption = "${widgets.memenu.effects.activate}";
            return;
         }
         if(_SafeStr_6683.secondsLeft > 86400)
         {
            _SafeStr_7003.caption = "${widgets.memenu.effects.active.daysleft}";
            _loc8_ = _SafeStr_7003.text;
            _loc7_ = Math.floor(_SafeStr_6683.secondsLeft / 86400);
            _loc8_ = _loc8_.replace("%days_left%",_loc7_);
         }
         else
         {
            _SafeStr_7003.caption = "${widgets.memenu.effects.active.timeleft}";
            _loc8_ = _SafeStr_7003.text;
            _loc9_ = _SafeStr_6683.secondsLeft;
            _loc1_ = Math.floor(_loc9_ / 3600);
            _loc3_ = Math.floor(_loc9_ / 60) % 60;
            _loc2_ = _loc9_ % 60;
            _loc5_ = _loc1_ < 10 ? "0" : "";
            _loc4_ = _loc3_ < 10 ? "0" : "";
            _loc6_ = _loc2_ < 10 ? "0" : "";
            if(_loc1_ > 0)
            {
               _loc8_ = _loc8_.replace("%time_left%",_loc5_ + _loc1_ + ":" + _loc4_ + _loc3_ + ":" + _loc6_ + _loc2_);
            }
            else
            {
               _loc8_ = _loc8_.replace("%time_left%",_loc4_ + _loc3_ + ":" + _loc6_ + _loc2_);
            }
         }
         _SafeStr_7003.text = _loc8_;
      }
      
      public function update() : void
      {
         var _loc7_:_SafeCls_5959 = null;
         if(!_window)
         {
            _window = _SafeStr_6541.windowManager.createWindow("","",4,0,16) as _SafeCls_5986;
         }
         while(_window.numChildren > 0)
         {
            _loc7_ = _window.removeChildAt(0);
            _loc7_.dispose();
         }
         _bar = null;
         _hilite = null;
         _SafeStr_7003 = null;
         var _loc2_:String = "";
         if(_SafeStr_6683.isInUse)
         {
            _loc2_ = "memenu_effect_selected";
         }
         else if(_SafeStr_6683.isActive)
         {
            _loc2_ = "memenu_effect_unselected";
         }
         else
         {
            _loc2_ = "memenu_effect_inactive";
         }
         var _loc5_:XmlAsset = _SafeStr_6541.assets.getAssetByName(_loc2_) as XmlAsset;
         var _loc6_:_SafeCls_5986 = _SafeStr_6541.windowManager.buildFromXML(null.content as XML) as _SafeCls_5986;
         _window.addChild(_loc6_);
         var _loc3_:ITextWindow = _window.findChildByName("effect_name") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = "${fx_" + _SafeStr_6683.type + "}";
         }
         var _loc8_:ITextWindow = _window.findChildByName("effect_amount") as ITextWindow;
         if(_loc8_ != null)
         {
            _loc8_.caption = _SafeStr_6683.amountInInventory + "";
         }
         var _loc1_:_SafeCls_5986 = _window.findChildByName("effect_amount_bg1") as _SafeCls_5986;
         if(_SafeStr_6683.amountInInventory < 2)
         {
            if(_loc1_ != null)
            {
               _loc1_.visible = false;
            }
         }
         if(_loc2_ == "memenu_effect_inactive")
         {
            var _loc4_:_SafeCls_5973 = _window.findChildByName("activate_effect") as _SafeCls_5973;
            if(_loc4_ != null)
            {
               null.addEventListener("WME_CLICK",onMouseEvent);
            }
         }
         else
         {
            _loc6_.addEventListener("WME_CLICK",onMouseEvent);
            if(_SafeStr_6683.isActive)
            {
               _loc6_.addEventListener("WME_OVER",onMouseEvent);
               _loc6_.addEventListener("WME_OUT",onMouseEvent);
            }
            if(_SafeStr_6683.isInUse)
            {
               setElementImage("effect_hilite","memenu_fx_pause");
            }
            else
            {
               setElementImage("effect_hilite","memenu_fx_play");
            }
            _hilite = _window.findChildByName("effect_hilite");
            _hilite.visible = false;
         }
         setTimeLeft();
         _bar = _window.findChildByName("loader_bar");
         if(_bar != null)
         {
            _maxWidth = _bar.width;
            _SafeStr_6799.start();
            onUpdate();
         }
         if(_SafeStr_6683.icon)
         {
            setElementBitmap("effect_icon",_SafeStr_6683.icon);
         }
         _window.rectangle = _loc6_.rectangle;
      }
      
      private function setElementBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_6139 = _window.findChildByName(param1) as _SafeCls_6139;
         if(_loc3_ != null)
         {
            if(_loc3_.bitmap)
            {
               _loc3_.bitmap.dispose();
            }
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(0,0));
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         switch(param1.type)
         {
            case "WME_OVER":
               if(_hilite != null)
               {
                  _hilite.visible = true;
               }
               break;
            case "WME_OUT":
               if(_hilite != null)
               {
                  _hilite.visible = false;
               }
               break;
            case "WME_CLICK":
               _SafeStr_6541.selectEffect(_SafeStr_6683.type,_SafeStr_6683.isInUse);
         }
      }
      
      private function setElementImage(param1:String, param2:String) : void
      {
         var _loc4_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param2) as BitmapDataAsset;
         var _loc3_:BitmapData = _loc4_.content as BitmapData;
         setElementBitmap(param1,_loc3_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6146 = "_-iB"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6683 = "_-126"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7003 = "_-823"
 */
