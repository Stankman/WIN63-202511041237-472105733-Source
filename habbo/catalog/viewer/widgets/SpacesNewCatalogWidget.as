package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.IItemGrid;
   import com.sulake.habbo.catalog.viewer.ProductContainer;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetUpdateRoomPreviewEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   
   public class SpacesNewCatalogWidget extends ItemGridCatalogWidget implements _SafeCls_47, _SafeCls_6184, IItemGrid
   {
      
      private var _SafeStr_8389:Array = ["wallpaper","floor","landscape"];
      
      private var _SafeStr_6716:Array = [];
      
      private var _selectedGroup:int = 0;
      
      private var _SafeStr_7900:Array = [0,0,0];
      
      private var _SafeStr_7189:ISelectorWindow;
      
      private var _SafeStr_3507:Array = ["group.walls","group.floors","group.views"];
      
      public function SpacesNewCatalogWidget(param1:_SafeCls_5986, param2:ISessionDataManager, param3:String)
      {
         super(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         for each(var _loc2_ in _SafeStr_6716)
         {
            for each(var _loc1_ in _loc2_)
            {
               _loc1_.dispose();
            }
         }
         _SafeStr_6716 = null;
      }
      
      override public function init() : Boolean
      {
         _SafeCls_48.log("Init Item Group Catalog Widget (Spaces New)");
         createOfferGroups();
         if(!super.init())
         {
            return false;
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         _SafeStr_7189 = _window.findChildByName("groups") as ISelectorWindow;
         if(_SafeStr_7189)
         {
            var _loc2_:int = 0;
            while(0 < _SafeStr_7189.numSelectables)
            {
               var _loc1_:_SafeCls_5959 = _SafeStr_7189.getSelectableAt(0);
               if(null is ISelectableWindow)
               {
                  null.addEventListener("WE_SELECTED",onSelectGroup);
               }
               _loc2_++;
            }
         }
         switchCategory(_SafeStr_3507[_selectedGroup]);
         updateRoomPreview();
         return true;
      }
      
      public function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         var _loc3_:int = int(_SafeStr_7900[_selectedGroup]);
         var _loc2_:_SafeCls_5979 = _SafeStr_6716[_selectedGroup][_loc3_];
         this.select(_loc2_.gridItem,false);
      }
      
      public function selectIndex(param1:int) : void
      {
         var _loc2_:_SafeCls_5979 = null;
         if(param1 > -1 && param1 < _itemGrid.numGridItems)
         {
            _loc2_ = _SafeStr_6716[_selectedGroup][param1];
            this.select(_loc2_.gridItem,false);
         }
      }
      
      override public function select(param1:_SafeCls_6141, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         super.select(param1,false);
         var _loc3_:_SafeCls_5979 = (param1 as ProductContainer).offer;
         if(_loc3_ == null)
         {
            return;
         }
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(_loc3_.product.extraParam));
         _SafeStr_7900[_selectedGroup] = (_SafeStr_6716[_selectedGroup] as Vector.<_SafeCls_5979>).indexOf(_loc3_);
         updateRoomPreview();
      }
      
      private function updateRoomPreview() : void
      {
         var _loc5_:int = int(_SafeStr_7900[0]);
         var _loc6_:int = int(_SafeStr_7900[1]);
         var _loc3_:int = int(_SafeStr_7900[2]);
         var _loc2_:_SafeCls_5979 = _SafeStr_6716[0].length > _loc5_ ? _SafeStr_6716[0][_loc5_] : null;
         var _loc4_:_SafeCls_5979 = _SafeStr_6716[1].length > _loc6_ ? _SafeStr_6716[1][_loc6_] : null;
         var _loc1_:_SafeCls_5979 = _SafeStr_6716[2].length > _loc3_ ? _SafeStr_6716[2][_loc3_] : null;
         if(!_loc4_ || !_loc2_ || !_loc1_)
         {
            return;
         }
         events.dispatchEvent(new CatalogWidgetUpdateRoomPreviewEvent(_loc4_.product.extraParam,_loc2_.product.extraParam,_loc1_.product.extraParam,64));
      }
      
      private function createOfferGroups() : Boolean
      {
         var _loc2_:_SafeCls_6006 = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         for each(var _loc1_ in page.offers)
         {
            if(!(_loc1_.pricingModel == "pricing_model_single" || _loc1_.pricingModel == "pricing_model_multi"))
            {
               continue;
            }
            _loc2_ = _loc1_.product;
            if(_loc2_ == null)
            {
               continue;
            }
            _loc3_ = _loc2_.productClassId;
            if(!(_loc2_.productType == "i" || _loc2_.productType == "s"))
            {
               continue;
            }
            if(_loc2_.furnitureData == null)
            {
               continue;
            }
            _loc4_ = _loc2_.furnitureData.className;
            _loc5_ = int(_SafeStr_8389.indexOf(_loc4_));
            if(_SafeStr_8389.indexOf(_loc4_) == -1)
            {
               _SafeStr_8389.push(_loc4_);
            }
            while(_SafeStr_6716.length < _SafeStr_8389.length)
            {
               _SafeStr_6716.push(new Vector.<_SafeCls_5979>(0));
            }
            switch(_loc4_)
            {
               case "floor":
                  (_SafeStr_6716[_loc5_] as Vector.<_SafeCls_5979>).push(_loc1_);
                  break;
               case "wallpaper":
                  (_SafeStr_6716[_loc5_] as Vector.<_SafeCls_5979>).push(_loc1_);
                  break;
               case "landscape":
                  (_SafeStr_6716[_loc5_] as Vector.<_SafeCls_5979>).push(_loc1_);
                  break;
               default:
                  _SafeCls_48.log("[Spaces Catalog Widget] : " + _loc4_);
            }
         }
         page.replaceOffers(new Vector.<_SafeCls_5979>(0),false);
         return true;
      }
      
      private function onSelectGroup(param1:_SafeCls_5966) : void
      {
         var _loc3_:ISelectableWindow = param1.target as ISelectableWindow;
         if(_loc3_)
         {
            var _loc2_:int = _SafeStr_7189.getSelectableIndex(_loc3_);
            _SafeCls_48.log("select: " + [_loc3_.name,0]);
            switchCategory(_loc3_.name);
         }
      }
      
      private function switchCategory(param1:String) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_SafeStr_7189)
         {
            return;
         }
         _SafeStr_7189.setSelected(_SafeStr_7189.getSelectableByName(param1));
         var _loc5_:int = -1;
         switch(param1)
         {
            case "group.walls":
               _loc5_ = 0;
               break;
            case "group.floors":
               _loc5_ = 1;
               break;
            case "group.views":
               _loc5_ = 2;
               break;
            default:
               _loc5_ = -1;
         }
         if(_loc5_ > -1)
         {
            if(_SafeStr_6922 != null)
            {
               _SafeStr_6922.deactivate();
            }
            _SafeStr_6922 = null;
            _selectedGroup = _loc5_;
            if(_itemGrid)
            {
               _itemGrid.destroyGridItems();
            }
            var _loc2_:Vector.<_SafeCls_5979> = _SafeStr_6716[_selectedGroup] == null ? new Vector.<_SafeCls_5979>(0) : _SafeStr_6716[_selectedGroup];
            page.replaceOffers(undefined,false);
            resetTimer();
            var _loc3_:Vector.<_SafeCls_5979> = populateItemGrid();
            loadItemGridGraphics(null,undefined);
            if(_SafeStr_6799)
            {
               _SafeStr_6799.start();
            }
            var _loc4_:int = int(_SafeStr_7900[_selectedGroup]);
            selectIndex(0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_6716 = "_-x1x"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_6922 = "_-e1Y"
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_7900 = "_-I3"
 * @identifier _SafeStr_8389 = "_-F1X"
 */
