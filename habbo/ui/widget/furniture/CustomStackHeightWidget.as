package com.sulake.habbo.ui.widget.furniture
{
   import _SafePkg_211._SafeCls_1065;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6219;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class CustomStackHeightWidget extends RoomWidgetBase
   {
      
      private static const SLIDER_RANGE:int = 10;
      
      private static const MAX_HEIGHT:int = 80;
      
      private static const SLIDER_BUTTON_WIDTH:int = 20;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2624:int;
      
      private var _ignoreCheckboxEvents:Boolean;
      
      public function CustomStackHeightWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
         _SafeCls_6219(param1).widget = this;
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         super.dispose();
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_5986(windowManager.buildFromXML(XML(assets.getAssetByName("custom_stack_height_xml").content)));
            _window.procedure = windowProcedure;
            _window.center();
            multiWalkCheckbox.addEventListener("WE_SELECTED",onMultiWalkChange);
            multiWalkCheckbox.addEventListener("WE_UNSELECTED",onMultiWalkChange);
         }
      }
      
      private function onMultiWalkChange(param1:_SafeCls_5966) : void
      {
         if(_ignoreCheckboxEvents)
         {
            return;
         }
         handler.container.connection.send(new _SafeCls_1065([_SafeStr_2624,currentHeight,multiWalkMode]));
      }
      
      public function open(param1:int, param2:Number, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_2624 = param1;
         param2 = Math.min(param2,80);
         if(_window == null)
         {
            createWindow();
         }
         walkTileContainer.visible = param3;
         if(param3)
         {
            _ignoreCheckboxEvents = true;
            if(param4)
            {
               multiWalkCheckbox.select();
            }
            else
            {
               multiWalkCheckbox.unselect();
            }
            _ignoreCheckboxEvents = false;
         }
         _window.height = param3 ? _window.limits.maxHeight : int(_window.limits.minHeight);
         var _loc5_:String = param3 ? "walk" : "stack";
         _window.caption = localizations.getLocalization("widget.custom." + _loc5_ + ".height.title");
         _window.findChildByName("height_text").caption = localizations.getLocalization("widget.custom." + _loc5_ + ".height.text");
         _window.findChildByName("input_height").caption = param2.toString();
         updateSlider();
         _window.visible = true;
      }
      
      public function hide() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = false;
      }
      
      private function destroyWindow() : void
      {
         if(_window)
         {
            _window.procedure = null;
            _window.dispose();
            _window = null;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "button_floor_level":
                  altitude = 0;
                  sendCurrentHeight();
                  break;
               case "button_above_stack":
                  handler.container.connection.send(new _SafeCls_1065([_SafeStr_2624,-100]));
                  break;
               case "header_button_close":
                  destroyWindow();
                  break;
               case "slider":
                  _window.findChildByName("slider_button").x = WindowMouseEvent(param1).localX;
                  sendCurrentHeight();
            }
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            var _loc3_:* = param2.name;
            if("slider_button" === _loc3_)
            {
               sendCurrentHeight();
            }
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            _loc3_ = param2.name;
            if("slider_button" === _loc3_)
            {
               updateHeightSelection(true);
               sendCurrentHeight();
            }
         }
         else if(param1.type == "WE_RELOCATED")
         {
            _loc3_ = param2.name;
            if("slider_button" === _loc3_)
            {
               updateHeightSelection();
            }
         }
         else if(param1.type == "WKE_KEY_DOWN")
         {
            if(param2.name == "input_height")
            {
               if(WindowKeyboardEvent(param1).keyCode == 13)
               {
                  updateSlider();
                  sendCurrentHeight();
               }
            }
         }
      }
      
      private function sendCurrentHeight() : void
      {
         handler.container.connection.send(new _SafeCls_1065([_SafeStr_2624,currentHeight]));
      }
      
      private function get currentHeight() : int
      {
         return parseFloat(_window.findChildByName("input_height").caption) * 100;
      }
      
      private function get multiWalkMode() : Boolean
      {
         return multiWalkCheckbox.isSelected;
      }
      
      private function updateSlider() : void
      {
         var _loc3_:Number = parseFloat(_window.findChildByName("input_height").caption);
         var _loc1_:Number = _loc3_ / 10;
         _loc1_ = Math.min(_loc1_,1);
         var _loc2_:Number = _window.findChildByName("slider").width - 20;
         _window.procedure = null;
         _window.findChildByName("slider_button").x = _loc2_ * _loc1_;
         _window.procedure = windowProcedure;
      }
      
      private function updateHeightSelection(param1:Boolean = false) : void
      {
         var _loc4_:int = param1 ? 1 : 100;
         var _loc3_:Number = _window.findChildByName("slider").width - 20;
         var _loc2_:Number = _window.findChildByName("slider_button").x / _loc3_;
         var _loc5_:Number = _loc2_ * 10 * _loc4_;
         _window.findChildByName("input_height").caption = (int(_loc5_) / (_loc4_ * 1)).toString();
      }
      
      private function get handler() : _SafeCls_6219
      {
         return _SafeStr_6562 as _SafeCls_6219;
      }
      
      private function set altitude(param1:Number) : void
      {
         if(_window != null)
         {
            _window.findChildByName("input_height").caption = param1.toString();
            updateSlider();
         }
      }
      
      public function updateHeight(param1:int, param2:Number) : void
      {
         if(_SafeStr_2624 == param1)
         {
            altitude = param2;
         }
      }
      
      private function get walkTileContainer() : _SafeCls_5986
      {
         return _window.findChildByName("walktile_container") as _SafeCls_5986;
      }
      
      private function get multiWalkCheckbox() : _SafeCls_6016
      {
         return _window.findChildByName("multiwalk_checkbox") as _SafeCls_6016;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_1065 = "_-dP"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6219 = "_-q"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafeStr_2624 = "_-iO"
 * @identifier _SafeStr_6562 = "_-61m"
 */
