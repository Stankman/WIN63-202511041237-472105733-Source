package com.sulake.habbo.inventory.bots
{
   import _SafePkg_1726._SafeCls_2050;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BotGridItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_2158:_SafeCls_2050;
      
      private var _window:_SafeCls_5986;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _SafeStr_8364:Boolean;
      
      private var _SafeStr_6543:BotsView;
      
      private var _SafeStr_8898:int = -1;
      
      private var _SafeStr_8261:Boolean;
      
      private var _isUnseen:Boolean;
      
      public function BotGridItem(param1:BotsView, param2:_SafeCls_2050, param3:_SafeCls_4295, param4:_SafeCls_55, param5:Boolean)
      {
         super();
         if(param1 == null || param2 == null || param3 == null || param4 == null)
         {
            return;
         }
         _assets = param4;
         _SafeStr_6543 = param1;
         _SafeStr_2158 = param2;
         _isUnseen = param5;
         var _loc7_:XmlAsset = param4.getAssetByName("inventory_thumb_xml") as XmlAsset;
         if(_loc7_ == null || _loc7_.content == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc7_.content as XML) as _SafeCls_5986;
         _window.procedure = eventHandler;
         var _loc6_:BitmapData = param1.getGridItemImage(param2);
         setImage(_loc6_);
         updateStatusGraphics();
      }
      
      public function dispose() : void
      {
         _assets = null;
         _SafeStr_6543 = null;
         _SafeStr_2158 = null;
         _SafeStr_7308 = null;
         _SafeStr_8898 = -1;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WME_DOWN":
               _SafeStr_6543.setSelectedGridItem(this);
               _SafeStr_8261 = true;
               break;
            case "WME_UP":
               _SafeStr_8261 = false;
               break;
            case "WME_OUT":
               if(_SafeStr_8261)
               {
                  _SafeStr_8261 = false;
                  _SafeStr_6543.placeItemToRoom(_SafeStr_2158.id,true);
               }
         }
      }
      
      public function setImage(param1:BitmapData) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByName("bitmap") as _SafeCls_6139;
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height);
         _loc2_.fillRect(_loc2_.rect,0);
         _loc2_.copyPixels(param1,param1.rect,new Point(_loc2_.width / 2 - param1.width / 2,_loc2_.height / 2 - param1.height / 2));
         if(_loc3_.bitmap)
         {
            _loc3_.bitmap.dispose();
         }
         _loc3_.bitmap = _loc2_;
      }
      
      public function setUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            updateStatusGraphics();
         }
      }
      
      public function setSelected(param1:Boolean) : void
      {
         if(_SafeStr_8364 != param1)
         {
            _SafeStr_8364 = param1;
            if(!_window || !_SafeStr_7308)
            {
               return;
            }
            updateStatusGraphics();
         }
      }
      
      private function updateStatusGraphics() : void
      {
         var _loc1_:_SafeCls_5959 = _window.findChildByName("outline");
         if(_loc1_ != null)
         {
            _loc1_.visible = _SafeStr_8364;
         }
         if(!_SafeStr_7308)
         {
            _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         }
         _SafeStr_7308.color = _isUnseen ? 10275685 : 13421772;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      public function get data() : _SafeCls_2050
      {
         return _SafeStr_2158;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_2050 = "_-a1F"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1726 = "_-02y"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_8261 = "_-HM"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_8898 = "_-rb"
 */
