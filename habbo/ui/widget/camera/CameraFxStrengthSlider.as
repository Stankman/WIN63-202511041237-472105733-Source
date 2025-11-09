package com.sulake.habbo.ui.widget.camera
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CameraFxStrengthSlider
   {
      
      private var _SafeStr_6543:CameraPhotoLab;
      
      private var _SafeStr_7170:_SafeCls_5986;
      
      private var _SafeStr_7552:BitmapData;
      
      private var _SafeStr_7682:BitmapData;
      
      private var _activeBaseArea:_SafeCls_6139;
      
      private var _sliderBaseWidth:int;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_9663:int = 0;
      
      public function CameraFxStrengthSlider(param1:CameraPhotoLab, param2:_SafeCls_5986, param3:_SafeCls_55)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7170 = param2;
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
      
      public function disable() : void
      {
         _SafeStr_7170.visible = false;
      }
      
      public function enable() : void
      {
         _SafeStr_7170.visible = true;
      }
      
      public function getScale() : int
      {
         return _referenceWidth;
      }
      
      public function setValue(param1:int) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         if(_SafeStr_7170 != null)
         {
            _loc2_ = _SafeStr_7170.findChildByName("slider_button");
            if(_loc2_ != null)
            {
               _loc2_.x = param1;
            }
         }
      }
      
      private function buttonProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_RELOCATED")
         {
            if(_activeBaseArea)
            {
               _activeBaseArea.width = param2.x / _referenceWidth * _sliderBaseWidth;
            }
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _SafeStr_6543.setSelectedFxValue(param2.x);
         }
      }
      
      private function shaftProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_DOWN" && param2.name == "shaft_click_area")
         {
            _loc3_ = WindowMouseEvent(param1).localX - _SafeStr_9663;
            setValue(_loc3_);
            _SafeStr_6543.setSelectedFxValue(_loc3_);
         }
      }
      
      private function displaySlider() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_6139 = null;
         if(_SafeStr_7170 == null)
         {
            return;
         }
         var _loc1_:IRegionWindow = _SafeStr_7170.findChildByName("shaft_click_area") as IRegionWindow;
         if(_loc1_)
         {
            _loc1_.procedure = shaftProcedure;
         }
         _loc2_ = _SafeStr_7170.findChildByName("slider_base") as _SafeCls_6139;
         if(_loc2_ != null && _SafeStr_7552 != null)
         {
            _sliderBaseWidth = _loc2_.width;
            _loc2_.bitmap = new BitmapData(_SafeStr_7552.width,_SafeStr_7552.height,true,16777215);
            _loc2_.bitmap.copyPixels(_SafeStr_7552,_SafeStr_7552.rect,new Point(0,0),null,null,true);
            _activeBaseArea = _loc2_;
         }
         _loc3_ = _SafeStr_7170.findChildByName("slider_movement_area") as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.findChildByName("slider_button") as _SafeCls_6139;
            if(_loc2_ != null && _SafeStr_7682 != null)
            {
               _loc2_.bitmap = new BitmapData(_SafeStr_7682.width,_SafeStr_7682.height,true,16777215);
               _loc2_.bitmap.copyPixels(_SafeStr_7682,_SafeStr_7682.rect,new Point(0,0),null,null,true);
               _loc2_.procedure = buttonProcedure;
               _referenceWidth = _loc3_.width - _loc2_.width;
               _SafeStr_9663 = (_sliderBaseWidth - _referenceWidth) / 2;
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
         _loc2_ = BitmapDataAsset(param1.getAssetByName("camera_fx_slider_bottom_active"));
         _SafeStr_7552 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("camera_fx_slider_button"));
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
 * @identifier _SafeStr_7682 = "_-MG"
 * @identifier _SafeStr_9663 = "_-7B"
 */
