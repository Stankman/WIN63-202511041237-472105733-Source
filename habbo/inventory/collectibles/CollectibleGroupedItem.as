package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_1413._SafeCls_2029;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.widgets._SafeCls_6153;
   
   public class CollectibleGroupedItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_8447:RenderableTradeNftItem;
      
      private var _SafeStr_6684:_SafeCls_58;
      
      private var _SafeStr_8364:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _isUnseen:Boolean;
      
      private var _SafeStr_6558:CollectiblesModel;
      
      private var _name:String;
      
      public function CollectibleGroupedItem(param1:_SafeCls_2029, param2:Vector.<Number>, param3:CollectiblesModel)
      {
         super();
         _SafeStr_8447 = new RenderableTradeNftItem(param1);
         _SafeStr_6684 = new _SafeCls_58();
         for each(var _loc4_ in param2)
         {
            _SafeStr_6684.add(_loc4_,false);
         }
         _SafeStr_6558 = param3;
         _isUnseen = false;
         this.isSelected = false;
         var _loc5_:XmlAsset = _SafeStr_6558.controller.assets.getAssetByName("inventory_thumb_nft_xml") as XmlAsset;
         if(_loc5_ == null || _loc5_.content == null)
         {
            return;
         }
         _window = _SafeStr_6558.controller.windowManager.buildFromXML(_loc5_.content as XML) as _SafeCls_5986;
         _window.procedure = itemEventProc;
         _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         _name = _SafeStr_6558.controller.catalog.collectorHub.getProductName(_SafeStr_8447);
         unlockedAssetCountChanged();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function initializeImage() : void
      {
         (nftIconWidget.widget as _SafeCls_6153).productInfo = _SafeStr_8447;
         _SafeStr_4000 = true;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4000;
      }
      
      public function get item() : _SafeCls_2029
      {
         return _SafeStr_8447.item;
      }
      
      public function addAssetId(param1:Number) : void
      {
         _SafeStr_6684.add(param1,false);
         unlockedAssetCountChanged();
      }
      
      public function get assetIds() : Array
      {
         return _SafeStr_6684.getKeys();
      }
      
      public function pop(param1:int) : Vector.<Number>
      {
         var _loc2_:Boolean = false;
         var _loc3_:Vector.<Number> = new Vector.<Number>();
         for each(var _loc4_ in _SafeStr_6684.getKeys())
         {
            _loc2_ = _SafeStr_6684.getValue(_loc4_);
            if(!_loc2_)
            {
               _loc3_.push(_loc4_);
            }
            if(_loc3_.length >= param1)
            {
               break;
            }
         }
         return _loc3_;
      }
      
      public function removeAssetId(param1:Number) : Boolean
      {
         if(_SafeStr_6684.hasKey(param1))
         {
            _SafeStr_6684.remove(param1);
            unlockedAssetCountChanged();
            return true;
         }
         return false;
      }
      
      public function hasAsset(param1:Number, param2:Boolean = false) : Boolean
      {
         if(_SafeStr_6684.hasKey(param1))
         {
            var _loc3_:Boolean = _SafeStr_6684.getValue(param1);
            return false == param2;
         }
         return false;
      }
      
      public function lockAsset(param1:Number, param2:Boolean = false) : Boolean
      {
         if(!_SafeStr_6684.hasKey(param1))
         {
            return false;
         }
         var _loc3_:Boolean = _SafeStr_6684.getValue(param1);
         if(_loc3_ && param2)
         {
            _SafeStr_6684.remove(param1);
            _SafeStr_6684.add(param1,false);
            unlockedAssetCountChanged();
            return true;
         }
         if(!_loc3_ && !param2)
         {
            _SafeStr_6684.remove(param1);
            _SafeStr_6684.add(param1,true);
            unlockedAssetCountChanged();
            return true;
         }
         return false;
      }
      
      public function unlockAll() : void
      {
         for each(var _loc1_ in _SafeStr_6684.getKeys())
         {
            if(_SafeStr_6684.getValue(_loc1_))
            {
               _SafeStr_6684.remove(_loc1_);
               _SafeStr_6684.add(_loc1_,false);
               var _loc2_:Boolean = true;
            }
         }
      }
      
      public function get amount() : int
      {
         return _SafeStr_6684.length;
      }
      
      private function unlockedAssetCountChanged() : void
      {
         var _loc2_:int = unlockedAssetCount;
         numberContainer.visible = _loc2_ > 1;
         numberText.caption = String(_loc2_);
         var _loc1_:Number = _loc2_ == 0 ? 0.2 : 1;
         (nftIconWidget.widget as _SafeCls_6153).blend = _loc1_;
      }
      
      public function get unlockedAssetCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_6684.getValues())
         {
            if(!_loc2_)
            {
               _loc1_ += 1;
            }
         }
         return _loc1_;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8364)
         {
            _SafeStr_6558.setSelected(null);
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_8364;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function itemEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               _SafeStr_6558.setSelected(this);
               break;
            case "WME_DOUBLE_CLICK":
               _SafeStr_6558.requestAddTrading(this,1);
         }
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         if(_SafeStr_7308 == null || _window == null)
         {
            return;
         }
         _SafeStr_7308.color = _isUnseen ? 10275685 : 13421772;
         _window.findChildByName("outline").visible = param1;
      }
      
      public function set isUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            this.isSelected = _SafeStr_8364;
         }
      }
      
      public function removeIntervalProcedure() : void
      {
         if(_window)
         {
            _window.procedure = null;
         }
      }
      
      protected function get nftIconWidget() : _SafeCls_6062
      {
         return _window.findChildByName("nft_icon") as _SafeCls_6062;
      }
      
      protected function get numberContainer() : _SafeCls_5986
      {
         return _window.findChildByName("number_container") as _SafeCls_5986;
      }
      
      protected function get numberText() : ITextWindow
      {
         return _window.findChildByName("number") as ITextWindow;
      }
      
      public function get renderableItem() : RenderableTradeNftItem
      {
         return _SafeStr_8447;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2029 = "_-3m"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6153 = "_-nY"
 * @identifier _SafePkg_1413 = "_-so"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6684 = "_-C1X"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_8447 = "_-F2i"
 */
