package com.sulake.habbo.roomevents.wired_setup.common
{
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.Event;
   
   public class SliderWindowControllerNew extends EventDispatcherWrapper
   {
      
      private var _SafeStr_7974:Number = 0;
      
      private var _SafeStr_7170:_SafeCls_5986;
      
      private var _SafeStr_7459:Boolean = false;
      
      private var _SafeStr_7614:Number = 0;
      
      private var _SafeStr_8132:Number = 1;
      
      private var _SafeStr_7631:Number = 0;
      
      public function SliderWindowControllerNew(param1:_SafeCls_5986, param2:Number = 0, param3:Number = 1, param4:Number = 0)
      {
         super();
         _SafeStr_7170 = param1;
         _SafeStr_7614 = param2;
         _SafeStr_8132 = param3;
         _SafeStr_7631 = param4;
         _SafeStr_7974 = 0;
         sliderButton.procedure = sliderProcedure;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7170.dispose();
         _SafeStr_7170 = null;
      }
      
      public function setValue(param1:Number, param2:Boolean = true, param3:Boolean = true) : void
      {
         param1 = Math.max(_SafeStr_7614,param1);
         param1 = Math.min(_SafeStr_8132,param1);
         _SafeStr_7974 = param1;
         if(param2)
         {
            updateSliderPosition();
         }
         if(param3)
         {
            dispatchEvent(new Event("change"));
         }
      }
      
      public function getValue() : Number
      {
         return _SafeStr_7974;
      }
      
      public function set min(param1:Number) : void
      {
         _SafeStr_7614 = param1;
      }
      
      public function set max(param1:Number) : void
      {
         _SafeStr_8132 = param1;
      }
      
      private function updateSliderPosition() : void
      {
         if(_SafeStr_7170 == null)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _SafeStr_7170.findChildByName("slider_button");
         if(_loc1_ != null)
         {
            _loc1_.x = getSliderPosition(_SafeStr_7974);
         }
         _loc1_.parent.invalidate();
      }
      
      private function getSliderPosition(param1:Number) : int
      {
         return int(referenceWidth * ((param1 - _SafeStr_7614) / (_SafeStr_8132 - _SafeStr_7614)));
      }
      
      private function getValueAtPosition(param1:Number) : Number
      {
         return param1 / referenceWidth * (_SafeStr_8132 - _SafeStr_7614) + _SafeStr_7614;
      }
      
      private function sliderProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.type == "WME_DOWN")
         {
            _SafeStr_7459 = true;
         }
         if(_SafeStr_7459)
         {
            if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
            {
               _SafeStr_7459 = false;
            }
         }
         if(!_SafeStr_7459 || param1.type != "WE_RELOCATED")
         {
            return;
         }
         if(_SafeStr_7631 != 0)
         {
            _loc4_ = getValueAtPosition(param2.x);
            _loc3_ = Math.round(_loc4_ / _SafeStr_7631) * _SafeStr_7631;
            setValue(_loc3_,false);
         }
      }
      
      public function moveSliderToRight() : void
      {
         var _loc1_:Number = NaN;
         _SafeStr_7459 = false;
         if(_SafeStr_7631 != 0)
         {
            _loc1_ = _SafeStr_7974 + _SafeStr_7631;
            setValue(_loc1_);
         }
      }
      
      public function moveSliderToLeft() : void
      {
         var _loc1_:Number = NaN;
         _SafeStr_7459 = false;
         if(_SafeStr_7631 != 0)
         {
            _loc1_ = _SafeStr_7974 - _SafeStr_7631;
            setValue(_loc1_);
         }
      }
      
      private function get referenceWidth() : int
      {
         return sliderMovementArea.width - sliderButton.width;
      }
      
      private function get sliderBase() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_7170.findChildByName("slider_base") as IStaticBitmapWrapperWindow;
      }
      
      private function get sliderMovementArea() : _SafeCls_5986
      {
         return _SafeStr_7170.findChildByName("slider_movement_area") as _SafeCls_5986;
      }
      
      private function get sliderButton() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_7170.findChildByName("slider_button") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7170 = "_-R1"
 * @identifier _SafeStr_7459 = "_-vm"
 * @identifier _SafeStr_7614 = "_-B1O"
 * @identifier _SafeStr_7631 = "_-5e"
 * @identifier _SafeStr_7974 = "_-Vv"
 * @identifier _SafeStr_8132 = "_-S1S"
 */
