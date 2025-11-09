package com.sulake.habbo.roomevents.wired_setup.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class SliderWindowController extends EventDispatcherWrapper
   {
      
      private var _SafeStr_7974:Number = 0;
      
      private var _SafeStr_7170:_SafeCls_5986;
      
      private var _SafeStr_7459:Boolean = false;
      
      private var _SafeStr_7552:BitmapData;
      
      private var _SafeStr_7682:BitmapData;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_7614:Number = 0;
      
      private var _SafeStr_8132:Number = 1;
      
      private var _SafeStr_7631:Number = 0;
      
      public function SliderWindowController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_5986, param3:_SafeCls_55, param4:Number = 0, param5:Number = 1, param6:Number = 0)
      {
         super();
         _SafeStr_7170 = _SafeCls_5986(param1.getXmlWindow("ude_slider"));
         param2.addChild(_SafeStr_7170);
         _SafeStr_7614 = param4;
         _SafeStr_8132 = param5;
         _SafeStr_7631 = param6;
         _SafeStr_7974 = 0;
         storeAssets(param3);
         displaySlider();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7170 = null;
         _SafeStr_7552 = null;
         _SafeStr_7682 = null;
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
         return int(_referenceWidth * ((param1 - _SafeStr_7614) / (_SafeStr_8132 - _SafeStr_7614)));
      }
      
      private function getValueAtPosition(param1:Number) : Number
      {
         return param1 / _referenceWidth * (_SafeStr_8132 - _SafeStr_7614) + _SafeStr_7614;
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
      
      private function sliderButtonRightProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Number = NaN;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_7459 = false;
            if(_SafeStr_7631 != 0)
            {
               _loc3_ = _SafeStr_7974 + _SafeStr_7631;
               setValue(_loc3_);
            }
         }
      }
      
      private function sliderButtonLeftProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Number = NaN;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_7459 = false;
            if(_SafeStr_7631 != 0)
            {
               _loc3_ = _SafeStr_7974 - _SafeStr_7631;
               setValue(_loc3_);
            }
         }
      }
      
      private function displaySlider() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc3_:_SafeCls_6139 = null;
         var _loc4_:_SafeCls_6112 = null;
         var _loc2_:_SafeCls_6112 = null;
         if(_SafeStr_7170 == null)
         {
            return;
         }
         _loc3_ = _SafeStr_7170.findChildByName("slider_base") as _SafeCls_6139;
         if(_loc3_ != null && _SafeStr_7552 != null)
         {
            _loc3_.bitmap = new BitmapData(_SafeStr_7552.width,_SafeStr_7552.height,true,16777215);
            _loc3_.bitmap.copyPixels(_SafeStr_7552,_SafeStr_7552.rect,new Point(0,0),null,null,true);
         }
         _loc1_ = _SafeStr_7170.findChildByName("slider_movement_area") as _SafeCls_5986;
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.findChildByName("slider_button") as _SafeCls_6139;
            if(_loc3_ != null && _SafeStr_7682 != null)
            {
               _loc3_.bitmap = new BitmapData(_SafeStr_7682.width,_SafeStr_7682.height,true,16777215);
               _loc3_.bitmap.copyPixels(_SafeStr_7682,_SafeStr_7682.rect,new Point(0,0),null,null,true);
               _loc3_.procedure = sliderProcedure;
               _referenceWidth = _loc1_.width - _loc3_.width;
            }
         }
         _loc2_ = _SafeStr_7170.findChildByName("slider_button_left") as _SafeCls_6112;
         if(_loc2_)
         {
            _loc2_.procedure = sliderButtonLeftProcedure;
         }
         _loc4_ = _SafeStr_7170.findChildByName("slider_button_right") as _SafeCls_6112;
         if(_loc4_)
         {
            _loc4_.procedure = sliderButtonRightProcedure;
         }
      }
      
      private function storeAssets(param1:_SafeCls_55) : void
      {
         var _loc2_:BitmapDataAsset = null;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = BitmapDataAsset(param1.getAssetByName("slider_bg_png"));
         _SafeStr_7552 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("slider_obj_png"));
         _SafeStr_7682 = BitmapData(_loc2_.content);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_7170 = "_-R1"
 * @identifier _SafeStr_7459 = "_-vm"
 * @identifier _SafeStr_7552 = "_-8O"
 * @identifier _SafeStr_7614 = "_-B1O"
 * @identifier _SafeStr_7631 = "_-5e"
 * @identifier _SafeStr_7682 = "_-MG"
 * @identifier _SafeStr_7974 = "_-Vv"
 * @identifier _SafeStr_8132 = "_-S1S"
 */
