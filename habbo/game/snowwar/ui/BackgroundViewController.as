package com.sulake.habbo.game.snowwar.ui
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BackgroundViewController implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _background:_SafeCls_5986;
      
      public function BackgroundViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6568 = param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_6568 = null;
         if(_background)
         {
            _background.dispose();
            _background = null;
         }
         _disposed = true;
      }
      
      public function get background() : _SafeCls_5959
      {
         if(!_background)
         {
            createView();
         }
         return _background;
      }
      
      private function createView() : void
      {
         var _loc1_:_SafeCls_6080 = _SafeStr_6568.windowManager.getDesktop(0);
         _background = WindowUtils.createWindow("snowwar_loading_background_xml",1) as _SafeCls_5986;
         _background.width = _loc1_.width;
         _background.height = _loc1_.height;
         _loc1_.addChildAt(_background,0);
         setBitmap("bg_sky","sky",_background);
         setBitmap("bg_sunshine","sunshine",_background);
         setBitmap("bg_vista_1","vista_1",_background,true);
         setBitmap("bg_vista_2","vista_2",_background,true);
         setBitmap("bg_vista_3","vista_3",_background,true);
      }
      
      private function setBitmap(param1:String, param2:String, param3:_SafeCls_5986, param4:Boolean = false) : void
      {
         var _loc9_:BitmapDataAsset = _SafeStr_6568.assets.getAssetByName(param1) as BitmapDataAsset;
         var _loc7_:_SafeCls_6139 = param3.findChildByName(param2) as _SafeCls_6139;
         var _loc5_:BitmapData = _loc9_.content as BitmapData;
         if(param4)
         {
            var _loc8_:BitmapData = new BitmapData(param3.width,_loc5_.height,true,0);
            var _loc6_:int = 0;
            while(0 < param3.width / _loc5_.width + 1)
            {
               null.copyPixels(_loc5_,_loc5_.rect,new Point(0 * _loc5_.width,0));
               _loc6_++;
            }
            _loc7_.bitmap = null;
         }
         else
         {
            _loc7_.bitmap = _loc5_;
            _loc7_.disposesBitmap = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6568 = "_-Yr"
 */
