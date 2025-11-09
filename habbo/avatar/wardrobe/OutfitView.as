package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class OutfitView
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6666:_SafeCls_6139;
      
      private var _SafeStr_8387:IStaticBitmapWrapperWindow;
      
      private var _button:_SafeCls_5973;
      
      private var _bgColor:int;
      
      private var _SafeStr_9873:int;
      
      private var _gradientColor:int;
      
      private var _SafeStr_9793:int;
      
      private var _active:Boolean;
      
      public function OutfitView(param1:_SafeCls_4295, param2:_SafeCls_55, param3:Boolean)
      {
         super();
         _windowManager = param1;
         _SafeStr_7240 = param2;
         var _loc4_:XmlAsset = _SafeStr_7240.getAssetByName("Outfit") as XmlAsset;
         _window = _SafeCls_5986(_windowManager.buildFromXML(_loc4_.content as XML));
         if(_window != null)
         {
            _SafeStr_6666 = _window.findChildByName("bitmap") as _SafeCls_6139;
            _SafeStr_8387 = _window.findChildByName("outfit_gradient") as IStaticBitmapWrapperWindow;
            _SafeStr_8387.visible = false;
            _button = _window.findChildByName("button") as _SafeCls_5973;
            if(!param3)
            {
               _button.disable();
            }
         }
      }
      
      public function dispose() : void
      {
         _windowManager = null;
         _SafeStr_7240 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         if(_SafeStr_6666)
         {
            _SafeStr_6666.dispose();
         }
         _SafeStr_6666 = null;
      }
      
      public function update(param1:BitmapData) : void
      {
         _SafeStr_6666.bitmap = new BitmapData(_SafeStr_6666.width,_SafeStr_6666.height,true,16777215);
         var _loc2_:int = (_SafeStr_6666.width - param1.width) / 2;
         var _loc3_:int = _SafeStr_6666.height - param1.height;
         _SafeStr_6666.bitmap.copyPixels(param1,param1.rect,new Point(_loc2_,_loc3_));
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         if(param1.type != "WME_CLICK")
         {
            if(param1.type == "WME_OVER")
            {
               _window.color = 13421772;
            }
            else if(param1.type == "WME_OUT")
            {
               _window.color = 6710886;
            }
         }
      }
      
      private function updateBackgroundColors() : void
      {
         _button.color = _active ? _SafeStr_9873 : _bgColor;
         if(_gradientColor == -1)
         {
            _SafeStr_8387.visible = false;
         }
         else
         {
            _SafeStr_8387.color = _active ? _SafeStr_9793 : _gradientColor;
            _SafeStr_8387.visible = true;
         }
      }
      
      public function setColors(param1:int, param2:int, param3:int, param4:int) : void
      {
         _bgColor = param1;
         _SafeStr_9873 = param2;
         _gradientColor = param3;
         _SafeStr_9793 = param4;
         updateBackgroundColors();
      }
      
      public function toggleActive(param1:Boolean) : void
      {
         _active = param1;
         updateBackgroundColors();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6666 = "_-ne"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_8387 = "_-p1F"
 * @identifier _SafeStr_9793 = "_-7j"
 * @identifier _SafeStr_9873 = "_-Z1O"
 */
