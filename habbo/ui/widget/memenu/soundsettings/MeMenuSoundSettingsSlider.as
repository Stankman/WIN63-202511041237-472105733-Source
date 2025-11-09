package com.sulake.habbo.ui.widget.memenu.soundsettings
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MeMenuSoundSettingsSlider
   {
      
      private var _SafeStr_8789:MeMenuSoundSettingsItem;
      
      private var _SafeStr_7170:_SafeCls_5986;
      
      private var _SafeStr_7552:BitmapData;
      
      private var _SafeStr_7682:BitmapData;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_7614:Number = 0;
      
      private var _SafeStr_8132:Number = 1;
      
      public function MeMenuSoundSettingsSlider(param1:MeMenuSoundSettingsItem, param2:_SafeCls_5986, param3:_SafeCls_55, param4:Number = 0, param5:Number = 1)
      {
         super();
         _SafeStr_8789 = param1;
         _SafeStr_7170 = param2;
         _SafeStr_7614 = param4;
         _SafeStr_8132 = param5;
         storeAssets(param3);
         displaySlider();
      }
      
      public function dispose() : void
      {
         _SafeStr_8789 = null;
         _SafeStr_7170 = null;
         _SafeStr_7552 = null;
         _SafeStr_7682 = null;
      }
      
      public function setValue(param1:Number) : void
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
      
      private function getSliderPosition(param1:Number) : int
      {
         return int(_referenceWidth * ((param1 - _SafeStr_7614) / (_SafeStr_8132 - _SafeStr_7614)));
      }
      
      private function getValue(param1:Number) : Number
      {
         return param1 / _referenceWidth * (_SafeStr_8132 - _SafeStr_7614) + _SafeStr_7614;
      }
      
      private function buttonProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_RELOCATED")
         {
            return;
         }
         _SafeStr_8789.saveVolume(getValue(param2.x),false);
      }
      
      private function displaySlider() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_6139 = null;
         if(_SafeStr_7170 == null)
         {
            return;
         }
         _loc2_ = _SafeStr_7170.findChildByName("slider_base") as _SafeCls_6139;
         if(_loc2_ != null && _SafeStr_7552 != null)
         {
            _loc2_.bitmap = new BitmapData(_SafeStr_7552.width,_SafeStr_7552.height,true,16777215);
            _loc2_.bitmap.copyPixels(_SafeStr_7552,_SafeStr_7552.rect,new Point(0,0),null,null,true);
         }
         _loc3_ = _SafeStr_7170.findChildByName("slider_movement_area") as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _loc1_ = _loc3_.findChildByName("slider_button") as _SafeCls_5986;
            if(_loc1_ != null)
            {
               _loc2_ = _loc1_.findChildByName("slider_bitmap") as _SafeCls_6139;
               if(_loc2_ != null && _SafeStr_7682 != null)
               {
                  _loc2_.bitmap = new BitmapData(_SafeStr_7682.width,_SafeStr_7682.height,true,16777215);
                  _loc2_.bitmap.copyPixels(_SafeStr_7682,_SafeStr_7682.rect,new Point(0,0),null,null,true);
                  _loc1_.procedure = buttonProcedure;
                  _referenceWidth = _loc3_.width - _loc2_.width;
               }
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
         _loc2_ = BitmapDataAsset(param1.getAssetByName("memenu_settings_slider_base"));
         _SafeStr_7552 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("memenu_settings_slider_button"));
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
 * @identifier _SafeStr_7170 = "_-R1"
 * @identifier _SafeStr_7552 = "_-8O"
 * @identifier _SafeStr_7614 = "_-B1O"
 * @identifier _SafeStr_7682 = "_-MG"
 * @identifier _SafeStr_8132 = "_-S1S"
 * @identifier _SafeStr_8789 = "_-42n"
 */
