package com.sulake.habbo.inventory.pets
{
   import _SafePkg_1391._SafeCls_1999;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PetsGridItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_2444:_SafeCls_1999;
      
      private var _window:_SafeCls_5986;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _SafeStr_8364:Boolean;
      
      private var _SafeStr_8390:PetsView;
      
      private var _SafeStr_8898:int = -1;
      
      private var _SafeStr_8261:Boolean;
      
      private var _isUnseen:Boolean;
      
      public function PetsGridItem(param1:PetsView, param2:_SafeCls_1999, param3:_SafeCls_4295, param4:_SafeCls_55, param5:Boolean)
      {
         super();
         if(param1 == null || param2 == null || param3 == null || param4 == null)
         {
            return;
         }
         _assets = param4;
         _SafeStr_8390 = param1;
         _SafeStr_2444 = param2;
         _isUnseen = param5;
         var _loc8_:XmlAsset = param4.getAssetByName("inventory_thumb_xml") as XmlAsset;
         if(_loc8_ == null || _loc8_.content == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc8_.content as XML) as _SafeCls_5986;
         _window.procedure = eventHandler;
         var _loc7_:int = 64;
         var _loc11_:int = 3;
         var _loc9_:Boolean = false;
         var _loc6_:String = null;
         if(param2.typeId == 15)
         {
            _loc7_ = 32;
            _loc11_ = 2;
            _loc9_ = true;
         }
         else if(param2.typeId == 35)
         {
            _loc7_ = 64;
            _loc11_ = 3;
            _loc9_ = true;
         }
         else if(param2.typeId == 26 || param2.typeId == 27)
         {
            _loc7_ = 32;
            _loc11_ = 3;
            _loc9_ = true;
         }
         else if(param2.typeId == 16)
         {
            _loc7_ = 32;
            _loc11_ = 2;
            _loc9_ = true;
            if(param2.level >= 7)
            {
               _loc6_ = "std";
            }
            else
            {
               _loc6_ = "grw" + param2.level;
            }
         }
         var _loc10_:BitmapData = param1.getPetImage(param2,_loc11_,_loc9_,this,_loc7_,_loc6_);
         setPetImage(_loc10_);
         updateStatusGraphics();
      }
      
      public function dispose() : void
      {
         _assets = null;
         _SafeStr_8390 = null;
         _SafeStr_2444 = null;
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
               _SafeStr_8390.setSelectedGridItem(this);
               _SafeStr_8261 = true;
               break;
            case "WME_UP":
               _SafeStr_8261 = false;
               break;
            case "WME_OUT":
               if(_SafeStr_8261)
               {
                  _SafeStr_8261 = false;
                  _SafeStr_8390.placePetToRoom(_SafeStr_2444.id,true);
               }
         }
      }
      
      public function setPetImage(param1:BitmapData) : void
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
      
      public function get pet() : _SafeCls_1999
      {
         return _SafeStr_2444;
      }
      
      public function set imageDownloadId(param1:int) : void
      {
         _SafeStr_8898 = param1;
      }
      
      public function get imageDownloadId() : int
      {
         return _SafeStr_8898;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_1999 = "_-nq"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafeStr_2444 = "_-S1P"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_8261 = "_-HM"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_8390 = "_-U1w"
 * @identifier _SafeStr_8898 = "_-rb"
 */
