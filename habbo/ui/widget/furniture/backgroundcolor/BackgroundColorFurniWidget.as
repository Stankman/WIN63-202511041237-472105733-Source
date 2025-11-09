package com.sulake.habbo.ui.widget.furniture.backgroundcolor
{
   import _SafePkg_184._SafeCls_761;
   import _SafePkg_211._SafeCls_1020;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.FurnitureBackgroundColorWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.ColorConverter;
   import flash.display.BitmapData;
   
   public class BackgroundColorFurniWidget extends RoomWidgetBase
   {
      
      private static const PARAMETER_HUE:String = "hue";
      
      private static const PARAMETER_SATURATION:String = "saturation";
      
      private static const PARAMETER_LIGHTNESS:String = "lightness";
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2624:int;
      
      private var _sliders:Vector.<BackgroundColorWidgetSlider> = new Vector.<BackgroundColorWidgetSlider>();
      
      private var _SafeStr_3328:int;
      
      private var _SafeStr_3412:int;
      
      private var _SafeStr_3326:int;
      
      public function BackgroundColorFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
         this.handler.widget = this;
      }
      
      public function get handler() : FurnitureBackgroundColorWidgetHandler
      {
         return _SafeStr_6562 as FurnitureBackgroundColorWidgetHandler;
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         super.dispose();
      }
      
      public function open(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_2624 = param1;
         _SafeStr_3328 = Math.max(param2,0);
         _SafeStr_3412 = Math.max(param3,0);
         _SafeStr_3326 = Math.max(param4,0);
         createWindow();
      }
      
      public function setParameterCallback(param1:String, param2:int) : void
      {
         switch(param1)
         {
            case "hue":
               _SafeStr_3328 = param2;
               break;
            case "saturation":
               _SafeStr_3412 = param2;
               break;
            case "lightness":
               _SafeStr_3326 = param2;
         }
         renderColorPreview();
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_6138(windowManager.buildFromXML(assets.getAssetByName("background_color_ui_xml").content as XML));
            _window.procedure = windowProcedure;
            _window.center();
            _sliders.push(new BackgroundColorWidgetSlider(this,"hue",_SafeCls_5986(_window.findChildByName("hue_container")),_SafeStr_3328));
            _sliders.push(new BackgroundColorWidgetSlider(this,"saturation",_SafeCls_5986(_window.findChildByName("saturation_container")),_SafeStr_3412));
            _sliders.push(new BackgroundColorWidgetSlider(this,"lightness",_SafeCls_5986(_window.findChildByName("lightness_container")),_SafeStr_3326));
         }
      }
      
      private function destroyWindow() : void
      {
         for each(var _loc1_ in _sliders)
         {
            _loc1_.dispose();
         }
         _sliders = new Vector.<BackgroundColorWidgetSlider>();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function renderColorPreview() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName("color_preview_bitmap"));
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,false);
         var _loc1_:uint = uint(ColorConverter.hslToRGB(((_SafeStr_3328 & 0xFF) << 16) + ((_SafeStr_3412 & 0xFF) << 8) + (_SafeStr_3326 & 0xFF)));
         _loc2_.fillRect(_loc2_.rect,_loc1_);
         _loc3_.bitmap = _loc2_;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 != null && param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "apply_button":
                  handler.container.connection.send(new _SafeCls_1020(_SafeStr_2624,_SafeStr_3328,_SafeStr_3412,_SafeStr_3326));
                  break;
               case "on_off_button":
                  handler.container.connection.send(new _SafeCls_761(_SafeStr_2624));
                  break;
               case "header_button_close":
                  destroyWindow();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_761 = "_-ky"
 * @identifier _SafeCls_1020 = "_-O22"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafeStr_2624 = "_-iO"
 * @identifier _SafeStr_3326 = "_-x18"
 * @identifier _SafeStr_3328 = "_-Yg"
 * @identifier _SafeStr_3412 = "_-ri"
 * @identifier _SafeStr_6562 = "_-61m"
 */
