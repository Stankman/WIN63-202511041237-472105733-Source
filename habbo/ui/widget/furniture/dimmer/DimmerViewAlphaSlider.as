package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class DimmerViewAlphaSlider
   {
      
      private var _SafeStr_6543:DimmerView;
      
      private var _SafeStr_7170:_SafeCls_5986;
      
      private var _SafeStr_7552:BitmapData;
      
      private var _SafeStr_7682:BitmapData;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_9663:int;
      
      private var _SafeStr_7614:int = 0;
      
      private var _SafeStr_8132:int = 255;
      
      public function DimmerViewAlphaSlider(param1:DimmerView, param2:_SafeCls_5986, param3:_SafeCls_55, param4:int = 0, param5:int = 255)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7170 = param2;
         _SafeStr_7614 = param4;
         _SafeStr_8132 = param5;
         storeAssets(param3);
         displaySlider();
      }
      
      public function dispose() : void
      {
         _SafeStr_6543 = null;
         _SafeStr_7170 = null;
         _SafeStr_7552 = null;
         _SafeStr_7682 = null;
      }
      
      public function setValue(param1:int) : void
      {
         if(_SafeStr_7170 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_7170.findChildByName("slider_button");
         if(_loc2_ != null)
         {
            _loc2_.x = getSliderPosition(param1);
         }
      }
      
      public function set min(param1:Number) : void
      {
         _SafeStr_7614 = param1;
         setValue(_SafeStr_6543.selectedBrightness);
      }
      
      public function set max(param1:Number) : void
      {
         _SafeStr_8132 = param1;
         setValue(_SafeStr_6543.selectedBrightness);
      }
      
      private function getSliderPosition(param1:int) : int
      {
         return int(_referenceWidth * ((param1 - _SafeStr_7614) / (_SafeStr_8132 - _SafeStr_7614)));
      }
      
      private function getValue(param1:Number) : int
      {
         return int(param1 / _referenceWidth * (_SafeStr_8132 - _SafeStr_7614)) + _SafeStr_7614;
      }
      
      private function buttonProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_UP" && param1.type != "WME_UP_OUTSIDE")
         {
            return;
         }
         _SafeStr_6543.selectedBrightness = getValue(param2.x);
      }
      
      private function displaySlider() : void
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc1_:_SafeCls_6139 = null;
         if(_SafeStr_7170 == null)
         {
            return;
         }
         _loc1_ = _SafeStr_7170.findChildByName("slider_base") as _SafeCls_6139;
         if(_loc1_ != null && _SafeStr_7552 != null)
         {
            _loc1_.bitmap = new BitmapData(_SafeStr_7552.width,_SafeStr_7552.height,true,16777215);
            _loc1_.bitmap.copyPixels(_SafeStr_7552,_SafeStr_7552.rect,new Point(0,0),null,null,true);
         }
         _loc2_ = _SafeStr_7170.findChildByName("slider_movement_area") as _SafeCls_5986;
         if(_loc2_ != null)
         {
            _loc1_ = _loc2_.findChildByName("slider_button") as _SafeCls_6139;
            if(_loc1_ != null && _SafeStr_7682 != null)
            {
               _loc1_.bitmap = new BitmapData(_SafeStr_7682.width,_SafeStr_7682.height,true,16777215);
               _loc1_.bitmap.copyPixels(_SafeStr_7682,_SafeStr_7682.rect,new Point(0,0),null,null,true);
               _loc1_.procedure = buttonProcedure;
               _referenceWidth = _loc2_.width - _loc1_.width;
            }
         }
      }
      
      private function storeAssets(param1:_SafeCls_55) : void
      {
         var _loc2_:BitmapDataAsset = null;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = BitmapDataAsset(param1.getAssetByName("dimmer_slider_base"));
         _SafeStr_7552 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("dimmer_slider_button"));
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
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7170 = "_-R1"
 * @identifier _SafeStr_7552 = "_-8O"
 * @identifier _SafeStr_7614 = "_-B1O"
 * @identifier _SafeStr_7682 = "_-MG"
 * @identifier _SafeStr_8132 = "_-S1S"
 * @identifier _SafeStr_9663 = "_-7B"
 */
