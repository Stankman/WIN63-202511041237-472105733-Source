package com.sulake.habbo.nux
{
   import _SafePkg_416._SafeCls_2112;
   import _SafePkg_416._SafeCls_2038;
   import _SafePkg_416._SafeCls_2126;
   import _SafePkg_275._SafeCls_1513;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.session.product._SafeCls_4306;
   
   public class NuxGiftSelectionView implements _SafeCls_4306
   {
      
      private var _frame:_SafeCls_6138;
      
      private var _SafeStr_6578:HabboNuxDialogs;
      
      private var _SafeStr_8544:_SafeCls_5986;
      
      private var _SafeStr_2869:Vector.<_SafeCls_2038>;
      
      private var _SafeStr_6633:int;
      
      private var _SafeStr_9170:Vector.<_SafeCls_1513>;
      
      public function NuxGiftSelectionView(param1:HabboNuxDialogs, param2:Vector.<_SafeCls_2038>)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_2869 = param2;
         _SafeStr_6633 = 0;
         _SafeStr_9170 = new Vector.<_SafeCls_1513>();
         if(_SafeStr_6578.sessionDataManager && _SafeStr_6578.sessionDataManager.loadProductData(this))
         {
            show();
         }
      }
      
      public function productDataReady() : void
      {
         show();
      }
      
      public function dispose() : void
      {
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
         _SafeStr_6578 = null;
         _SafeStr_8544 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
      
      private function hide() : void
      {
         if(_SafeStr_6578)
         {
            _SafeStr_6578.destroyNuxOfferView();
         }
      }
      
      private function show() : void
      {
         if(_frame != null)
         {
            _frame.dispose();
         }
         var _loc2_:XmlAsset = _SafeStr_6578.assets.getAssetByName("nux_gift_selection_xml") as XmlAsset;
         _frame = _SafeStr_6578.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_6138;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
         populateStep();
      }
      
      private function populateStep() : void
      {
         var _loc6_:int = 0;
         var _loc2_:_SafeCls_2112 = null;
         var _loc12_:_SafeCls_5986 = null;
         var _loc3_:ITextWindow = null;
         var _loc9_:_SafeCls_5973 = null;
         var _loc10_:_SafeCls_5986 = null;
         var _loc14_:IStaticBitmapWrapperWindow = null;
         var _loc13_:String = null;
         var _loc15_:int = 0;
         var _loc4_:_SafeCls_2126 = null;
         var _loc16_:String = null;
         var _loc8_:String = null;
         var _loc11_:_SafeCls_6043 = null;
         var _loc17_:String = null;
         if(!_SafeStr_2869 || !_SafeStr_2869.length)
         {
            return;
         }
         var _loc1_:_SafeCls_2038 = _SafeStr_2869[_SafeStr_6633];
         var _loc5_:IItemListWindow = _frame.findChildByName("nux_gift_selection_list") as IItemListWindow;
         if(!_SafeStr_8544)
         {
            _SafeStr_8544 = _loc5_.getListItemAt(0) as _SafeCls_5986;
         }
         _loc5_.removeListItems();
         var _loc7_:String = decodeURI(_SafeStr_6578.localizationManager.getLocalization("nux.gift.selection.separator",", "));
         _loc6_ = 0;
         while(_loc6_ < _loc1_.options.length)
         {
            _loc2_ = _loc1_.options[_loc6_];
            _loc12_ = _SafeStr_8544.clone() as _SafeCls_5986;
            _loc3_ = _loc12_.getChildByName("option_heading") as ITextWindow;
            _loc9_ = _loc12_.getChildByName("option_button") as _SafeCls_5973;
            _loc10_ = _loc12_.getChildByName("option_thumbnail") as _SafeCls_5986;
            _loc14_ = _loc10_.getChildByName("option_bitmap") as IStaticBitmapWrapperWindow;
            _loc13_ = "";
            if(_loc2_.productOfferList.length)
            {
               _loc15_ = 0;
               while(_loc15_ < _loc2_.productOfferList.length)
               {
                  _loc4_ = _loc2_.productOfferList[_loc15_];
                  _loc16_ = _loc4_.productCode;
                  _loc8_ = _loc4_.localizationKey;
                  if(_loc8_ != null)
                  {
                     _loc13_ += _SafeStr_6578.localizationManager.getLocalization(_loc8_,_loc8_);
                  }
                  else
                  {
                     _loc11_ = _SafeStr_6578.catalog.getProductData(_loc16_);
                     if(_loc11_ && _loc11_.name)
                     {
                        _loc13_ += _loc11_.name;
                     }
                     else
                     {
                        _loc13_ += _SafeStr_6578.localizationManager.getLocalization("product_" + _loc16_ + "_name","product_" + _loc16_ + "_name");
                     }
                  }
                  if(_loc15_ < _loc2_.productOfferList.length - 1)
                  {
                     _loc13_ += _loc7_;
                  }
                  _loc15_++;
               }
            }
            _loc17_ = _loc2_.thumbnailUrl;
            if(_loc17_)
            {
               _loc14_.assetUri = _SafeStr_6578.configuration.getProperty("image.library.url") + _loc17_;
            }
            _loc3_.text = _loc13_;
            _loc9_.name = _loc6_.toString();
            _loc9_.procedure = onSelectOption;
            _loc5_.addListItem(_loc12_);
            _loc6_++;
         }
         _loc5_.arrangeListItems();
         if(_SafeStr_2869.length > 1)
         {
            _frame.caption = _SafeStr_6578.localizationManager.getLocalization("nux.gift.selection.title") + " " + (_SafeStr_6633 + 1) + "/" + _SafeStr_2869.length;
         }
         _frame.center();
      }
      
      private function onSelectOption(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_2038 = null;
         var _loc6_:IItemListWindow = null;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1513 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_2869[_SafeStr_6633];
            _loc6_ = _frame.findChildByName("nux_gift_selection_list") as IItemListWindow;
            _loc4_ = _loc6_.getListItemIndex(param2.parent);
            if(_loc4_ == -1)
            {
               return;
            }
            _loc5_ = new _SafeCls_1513(_loc3_.dayIndex,_loc3_.stepIndex,_loc4_);
            _SafeStr_9170.push(_loc5_);
            _SafeStr_6633 = _SafeStr_6633 + 1;
            if(_SafeStr_6633 == _SafeStr_2869.length)
            {
               _SafeStr_6578.onSendGetGifts(_SafeStr_9170);
            }
            else
            {
               show();
            }
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1513 = "_-C1D"
 * @identifier _SafeCls_2038 = "_-P1G"
 * @identifier _SafeCls_2112 = "_-623"
 * @identifier _SafeCls_2126 = "_-u1n"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_275 = "_-yx"
 * @identifier _SafePkg_416 = "_-j1n"
 * @identifier _SafeStr_2869 = "_-YY"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6633 = "_-Hx"
 * @identifier _SafeStr_8544 = "_-y8"
 * @identifier _SafeStr_9170 = "_-x14"
 */
