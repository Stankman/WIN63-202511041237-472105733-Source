package com.sulake.habbo.inventory
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.recycler.FurniSlotItem;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class InventoryMainView
   {
      
      private static const COUNTER_MARGIN:int = 3;
      
      private const DEFAULT_VIEW_LOCATION:Point = new Point(120,150);
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6552:_SafeCls_6138;
      
      private var _SafeStr_6859:String;
      
      private var _SafeStr_8788:_SafeCls_5986;
      
      private var _SafeStr_7513:String;
      
      private var _SafeStr_9157:_SafeCls_5986;
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_8064:_SafeCls_5986;
      
      private var _SafeStr_7804:_SafeCls_5986;
      
      private var _SafeStr_8185:_SafeCls_5986;
      
      private var _SafeStr_8276:_SafeCls_5986;
      
      private var _SafeStr_8323:_SafeCls_5986;
      
      private var _SafeStr_8075:_SafeCls_5986;
      
      private var _SafeStr_9406:Dictionary;
      
      private var _SafeStr_9177:ITabButtonWindow;
      
      private var _SafeStr_8018:Boolean;
      
      private var _SafeStr_10026:int;
      
      public function InventoryMainView(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_7240 = param3;
         _windowManager = param2;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6552 ? _SafeStr_6552.visible : false;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_6552 ? _SafeStr_6552.getStateFlag(1) : false;
      }
      
      public function get emptyContainer() : _SafeCls_5986
      {
         if(!_SafeStr_6552)
         {
            return null;
         }
         return _SafeStr_6552.findChildByName("empty_container") as _SafeCls_5986;
      }
      
      public function get loadingContainer() : _SafeCls_5986
      {
         if(!_SafeStr_6552)
         {
            return null;
         }
         return _SafeStr_6552.findChildByName("loading_container") as _SafeCls_5986;
      }
      
      public function get mainContainer() : _SafeCls_5986
      {
         if(!_SafeStr_6552)
         {
            return null;
         }
         return _SafeStr_6552.findChildByName("contentArea") as _SafeCls_5986;
      }
      
      public function dispose() : void
      {
         _SafeStr_8064 = null;
         _SafeStr_7804 = null;
         _SafeStr_8323 = null;
         _SafeStr_8276 = null;
         _SafeStr_8185 = null;
         _SafeStr_8075 = null;
         _SafeStr_2452 = null;
         _SafeStr_8788 = null;
         _SafeStr_9157 = null;
         if(_SafeStr_6552)
         {
            _SafeStr_6552.dispose();
            _SafeStr_6552 = null;
         }
         if(_toolbar)
         {
            if(_toolbar.events)
            {
               _toolbar.events.removeEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
            }
            _toolbar = null;
         }
         _windowManager = null;
         _SafeStr_7240 = null;
      }
      
      private function getWindow() : _SafeCls_6138
      {
         var _loc4_:IAsset = null;
         var _loc1_:XmlAsset = null;
         if(!_SafeStr_6552)
         {
            _loc4_ = _SafeStr_7240.getAssetByName("inventory_xml");
            _loc1_ = XmlAsset(_loc4_);
            _SafeStr_9406 = new Dictionary();
            _SafeStr_6552 = _windowManager.buildFromXML(XML(_loc1_.content)) as _SafeCls_6138;
            if(_SafeStr_6552 != null)
            {
               _SafeStr_6552.position = DEFAULT_VIEW_LOCATION;
               _SafeStr_6552.visible = false;
               _SafeStr_6552.procedure = windowEventProc;
               _SafeStr_6552.setParamFlag(65536,_SafeStr_2452.getBoolean("inventory.allow.scaling"));
               extractWindow("furni");
               extractWindow("collectibles");
               extractWindow("pets");
               extractWindow("bots");
               extractWindow("badges");
               var _loc2_:ITabContextWindow = _SafeStr_6552.findChildByName("tabs") as ITabContextWindow;
               var _loc3_:Array = [];
               while(null.numTabItems > 0)
               {
                  var _loc5_:ITabButtonWindow = null.getTabItemAt(0);
                  null.push(null);
                  null.removeTabItem(null);
               }
               for each(_loc5_ in null)
               {
                  switch(_loc5_.name)
                  {
                     case "collectibles":
                        if(_SafeStr_2452.web3tradeEnabled)
                        {
                           _SafeStr_9177 = null;
                           _SafeStr_10026 = null.numTabItems;
                           if(_SafeStr_8018)
                           {
                              null.addTabItem(null);
                           }
                        }
                        break;
                     case "bots":
                        if(_SafeStr_2452.getBoolean("inventory.bots.enabled"))
                        {
                           null.addTabItem(null);
                        }
                        break;
                     case "rentables":
                        if(!_SafeStr_2452.mergeRentFurni && _SafeStr_2452.getBoolean("duckets.enabled"))
                        {
                           null.addTabItem(null);
                        }
                        break;
                     default:
                        null.addTabItem(null);
                  }
               }
               _SafeStr_2452.preparingInventoryView();
            }
            _SafeStr_2452.updateUnseenItemCounts();
         }
         if(_SafeStr_6552.y < 0)
         {
            _SafeStr_6552.y = 0;
         }
         if(_SafeStr_6552.x < 0)
         {
            _SafeStr_6552.x = 0;
         }
         return _SafeStr_6552;
      }
      
      public function disableNonTradingTabs(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ITabButtonWindow = null;
         var _loc3_:ITabContextWindow = _SafeStr_6552.findChildByName("tabs") as ITabContextWindow;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.numTabItems)
         {
            _loc2_ = _loc3_.getTabItemAt(_loc4_);
            if(_loc2_.name != "collectibles" && _loc2_.name != "furni")
            {
               Util.disableSection(_loc2_,param1);
            }
            _loc4_ += 1;
         }
      }
      
      public function showCollectiblesTab(param1:Boolean) : void
      {
         if(!_SafeStr_6552)
         {
            _SafeStr_8018 = param1;
            return;
         }
         var _loc2_:ITabContextWindow = _SafeStr_6552.findChildByName("tabs") as ITabContextWindow;
         if(_SafeStr_8018 && !param1)
         {
            _loc2_.removeTabItem(_SafeStr_9177);
         }
         else if(!_SafeStr_8018 && param1)
         {
            _loc2_.addTabItemAt(_SafeStr_9177,_SafeStr_10026);
         }
         _SafeStr_8018 = param1;
      }
      
      public function getCategoryViewId() : String
      {
         return _SafeStr_6859;
      }
      
      public function getSubCategoryViewId() : String
      {
         return _SafeStr_7513;
      }
      
      public function hideInventory() : void
      {
         _SafeStr_2452.closingInventoryView();
         var _loc1_:_SafeCls_5959 = getWindow();
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      public function showInventory() : void
      {
         var _loc1_:_SafeCls_5959 = getWindow();
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = true;
         _SafeStr_2452.inventoryViewOpened(_SafeStr_7513 && _SafeStr_7513.length > 0 ? _SafeStr_7513 : _SafeStr_6859);
      }
      
      public function toggleCategoryView(param1:String, param2:Boolean = true, param3:Boolean = false) : Boolean
      {
         var _loc4_:_SafeCls_5959 = getWindow();
         if(_loc4_ == null)
         {
            return false;
         }
         if(_loc4_.visible)
         {
            if(_SafeStr_6859 == param1)
            {
               if(param2)
               {
                  if(!WindowToggle.isHiddenByOtherWindows(_loc4_))
                  {
                     hideInventory();
                     return false;
                  }
                  _loc4_.activate();
               }
            }
            else
            {
               setViewToCategory(param1);
            }
         }
         else
         {
            if(param3 && _SafeStr_6859 != null && _SafeStr_6859 != param1)
            {
               setViewToCategory(param1);
            }
            _loc4_.visible = true;
            _loc4_.activate();
            if(param1 != _SafeStr_6859 || !_SafeStr_2452.isInventoryCategoryInit(param1))
            {
               setViewToCategory(param1);
            }
            _SafeStr_2452.inventoryViewOpened(param1);
         }
         return true;
      }
      
      public function toggleSubCategoryView(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:_SafeCls_5959 = getWindow();
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.visible)
         {
            if(_SafeStr_7513 == param1)
            {
               if(param2)
               {
                  _loc3_.visible = false;
               }
            }
            else
            {
               setSubViewToCategory(param1);
            }
         }
         else
         {
            _loc3_.visible = true;
            if(param1 != _SafeStr_7513)
            {
               setSubViewToCategory(param1);
            }
         }
      }
      
      public function updateSubCategoryView() : void
      {
         if(_SafeStr_7513 == null)
         {
            return;
         }
         setSubViewToCategory(_SafeStr_7513);
      }
      
      public function setToolbar(param1:IHabboToolbar) : void
      {
         _toolbar = param1;
         _toolbar.events.addEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
      }
      
      public function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            var _loc3_:String = ITabContextWindow(param2).selector.getSelected().name;
            if(null != _SafeStr_6859)
            {
               resetUnseenCounters(_SafeStr_6859);
               _SafeStr_2452.toggleInventoryPage(null);
            }
         }
         else if(param1.type == "WME_CLICK")
         {
            if(param2.name == "header_button_close")
            {
               hideInventory();
            }
            if(param2.name == "open_catalog_btn")
            {
               _SafeStr_2452.catalog.openCatalog();
            }
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            if(param2.name == "titlebar")
            {
               _SafeStr_6552.height = _SafeStr_6552.limits.minHeight;
            }
         }
      }
      
      public function updateUnseenFurniCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_8064)
         {
            _SafeStr_8064 = createCounter("furni");
         }
         updateCounter(_SafeStr_8064,param1);
      }
      
      public function updateUnseenRentedFurniCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_7804)
         {
            _SafeStr_7804 = createCounter("rentables");
         }
         updateCounter(_SafeStr_7804,param1);
      }
      
      public function updateUnseenPetsCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_8276)
         {
            _SafeStr_8276 = createCounter("pets");
         }
         updateCounter(_SafeStr_8276,param1);
         _SafeStr_2452.petsModel.updateView();
      }
      
      public function updateUnseenBadgeCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_8185)
         {
            _SafeStr_8185 = createCounter("badges");
         }
         updateCounter(_SafeStr_8185,param1);
         _SafeStr_2452.badgesModel.updateView();
      }
      
      public function updateUnseenBotCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_8323)
         {
            _SafeStr_8323 = createCounter("bots");
         }
         updateCounter(_SafeStr_8323,param1);
         _SafeStr_2452.botsModel.updateView();
      }
      
      public function updateUnseenCollectiblesCount(param1:int) : void
      {
         if(!_SafeStr_6552)
         {
            return;
         }
         if(!_SafeStr_8075)
         {
            _SafeStr_8075 = createCounter("collectibles");
         }
         updateCounter(_SafeStr_8075,param1);
         _SafeStr_2452.collectiblesModel.updateView();
      }
      
      public function getView(param1:String) : _SafeCls_5986
      {
         return _SafeStr_9406[param1] as _SafeCls_5986;
      }
      
      private function extractWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = mainContainer.getChildByName(param1);
         if(_loc2_)
         {
            _SafeStr_9406[param1] = mainContainer.removeChild(_loc2_);
         }
      }
      
      private function resetUnseenCounters(param1:String) : void
      {
         switch(param1)
         {
            case "furni":
               _SafeStr_2452.furniModel.resetUnseenItems();
               break;
            case "rentables":
               _SafeStr_2452.furniModel.resetUnseenItems();
               break;
            case "pets":
               _SafeStr_2452.petsModel.resetUnseenItems();
               break;
            case "badges":
               _SafeStr_2452.badgesModel.resetUnseenItems();
               break;
            case "collectibles":
               _SafeStr_2452.collectiblesModel.resetUnseenItems();
               break;
            case "bots":
               _SafeStr_2452.botsModel.resetUnseenItems();
         }
      }
      
      private function setViewToCategory(param1:String) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1 == "")
         {
            return;
         }
         if(emptyContainer)
         {
            emptyContainer.visible = false;
         }
         if(loadingContainer)
         {
            loadingContainer.visible = false;
         }
         _SafeStr_2452.checkCategoryInitilization(param1);
         if(mainContainer == null)
         {
            return;
         }
         mainContainer.removeChild(_SafeStr_8788);
         mainContainer.invalidate();
         var _loc2_:_SafeCls_5986 = _SafeStr_2452.getCategoryWindowContainer(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         mainContainer.addChild(_loc2_);
         _loc2_.height = mainContainer.height;
         _SafeStr_2452.updateView(param1);
         _SafeStr_8788 = _loc2_;
         _SafeStr_6859 = param1;
         var _loc3_:ITabContextWindow = _SafeStr_6552.findChildByName("tabs") as ITabContextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.selector.setSelected(_loc3_.selector.getSelectableByName(param1));
         emptyFurnimaticSlots();
      }
      
      private function emptyFurnimaticSlots() : void
      {
         var _loc2_:int = 0;
         var _loc1_:FurniSlotItem = null;
         var _loc3_:IRecycler = _SafeStr_2452.catalog.getRecycler();
         if(_loc3_ != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.numberOfSlots)
            {
               _loc1_ = _loc3_.getSlotContent(_loc2_);
               if(_loc1_ != null)
               {
                  _loc3_.releaseSlot(_loc2_);
               }
               _loc2_++;
            }
         }
      }
      
      private function enableScaling() : void
      {
         _SafeStr_6552.height = _SafeStr_6552.limits.minHeight;
         _SafeStr_6552.setParamFlag(65536,true);
         _SafeStr_6552.findChildByName("top_content").setParamFlag(2048,true);
      }
      
      private function disableScaling() : void
      {
         _SafeStr_6552.height = _SafeStr_6552.limits.minHeight;
         _SafeStr_6552.setParamFlag(65536,false);
         _SafeStr_6552.findChildByName("top_content").setParamFlag(2048,false);
      }
      
      private function setSubViewToCategory(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         _SafeStr_2452.checkCategoryInitilization(param1);
         var _loc2_:_SafeCls_5986 = _SafeStr_6552.findChildByName("subContentArea") as _SafeCls_5986;
         while(_loc2_.numChildren > 0)
         {
            _loc2_.removeChildAt(0);
         }
         var _loc3_:_SafeCls_5986 = _SafeStr_2452.getCategorySubWindowContainer(param1);
         if(_loc3_ != null)
         {
            disableScaling();
            _loc2_.visible = true;
            _loc3_.visible = true;
            _loc2_.addChild(_loc3_);
         }
         else
         {
            enableScaling();
            _loc2_.visible = false;
         }
         _loc2_.y = _SafeStr_6552.findChildByName("top_content").rectangle.bottom + 5;
         resizeToFitContents();
         if(_SafeStr_6552.parent != null)
         {
            if(_SafeStr_6552.x + _SafeStr_6552.width > _SafeStr_6552.parent.width)
            {
               _SafeStr_6552.x = _SafeStr_6552.parent.width - _SafeStr_6552.width;
            }
            if(_SafeStr_6552.y + _SafeStr_6552.height > _SafeStr_6552.parent.height)
            {
               _SafeStr_6552.y = (_SafeStr_6552.parent.height - _SafeStr_6552.height) * 0.5;
            }
            if(_SafeStr_6552.y < 0)
            {
               _SafeStr_6552.y = 0;
            }
         }
         _SafeStr_9157 = _loc3_;
         _SafeStr_7513 = param1;
      }
      
      public function resizeToFitContents() : void
      {
         var _loc1_:_SafeCls_5986 = _SafeStr_6552.findChildByName("subContentArea") as _SafeCls_5986;
         if(_loc1_.visible)
         {
            _loc1_.height = Util.getLowestPoint(_loc1_);
         }
         else
         {
            _loc1_.height = 0;
         }
         _SafeStr_6552.resizeToFitContent();
      }
      
      private function createCounter(param1:String) : _SafeCls_5986
      {
         var _loc3_:_SafeCls_5986 = _windowManager.createUnseenItemCounter();
         var _loc2_:_SafeCls_5986 = _SafeStr_6552.findChildByName(param1) as _SafeCls_5986;
         if(_loc2_)
         {
            _loc2_.addChild(_loc3_);
            _loc3_.x = _loc2_.width - _loc3_.width - 3;
            _loc3_.y = 3;
         }
         return _loc3_;
      }
      
      private function updateCounter(param1:_SafeCls_5986, param2:int) : void
      {
         var _loc5_:ILabelWindow = null;
         param1.findChildByName("count").caption = param2.toString();
         param1.visible = param2 > 0;
         var _loc3_:String = "";
         switch(param1)
         {
            case _SafeStr_8323:
               _loc3_ = "bots";
               break;
            case _SafeStr_8075:
               _loc3_ = "collectibles";
               break;
            case _SafeStr_8276:
               _loc3_ = "pets";
               break;
            case _SafeStr_8185:
               _loc3_ = "badges";
               break;
            case _SafeStr_8064:
               _loc3_ = "furni";
               break;
            case _SafeStr_7804:
               _loc3_ = "rentables";
               break;
            case _SafeStr_7804:
               _loc3_ = "rentables";
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6552.findChildByName(_loc3_) as _SafeCls_5986;
         if(_loc4_)
         {
            _loc5_ = _loc4_.getChildByTag("TITLE") as ILabelWindow;
            if(_loc5_)
            {
               if(param1.visible)
               {
                  _loc5_.margins.right = param1.width + 2 * 3;
               }
               else
               {
                  _loc5_.margins.right = _loc5_.margins.left;
               }
               _loc4_.width = _loc5_.width;
               param1.x = _loc4_.width - param1.width - 3;
            }
         }
      }
      
      public function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.iconId != "HTIE_ICON_INVENTORY")
         {
            return;
         }
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            if(_SafeStr_6859 == "pets")
            {
               toggleCategoryView("pets");
            }
            else if(_SafeStr_6859 == "furni")
            {
               toggleCategoryView("furni");
            }
            else if(_SafeStr_6859 == "rentables")
            {
               toggleCategoryView("rentables");
            }
            else if(_SafeStr_6859 == "badges")
            {
               toggleCategoryView("badges");
            }
            else if(_SafeStr_6859 == "bots")
            {
               toggleCategoryView("bots");
            }
            else if(_SafeStr_6859 == "collectibles")
            {
               toggleCategoryView("furni");
            }
            else if(_SafeStr_2452 != null)
            {
               _SafeStr_2452.toggleInventoryPage("furni");
            }
         }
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
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6859 = "_-aa"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7513 = "_-Ue"
 * @identifier _SafeStr_7804 = "_-4b"
 * @identifier _SafeStr_8018 = "_-PI"
 * @identifier _SafeStr_8064 = "_-421"
 * @identifier _SafeStr_8075 = "_-A8"
 * @identifier _SafeStr_8185 = "_-02m"
 * @identifier _SafeStr_8276 = "_-11b"
 * @identifier _SafeStr_8323 = "_-MI"
 * @identifier _SafeStr_8788 = "_-K12"
 * @identifier _SafeStr_9157 = "_-QI"
 * @identifier _SafeStr_9177 = "_-01d"
 * @identifier _SafeStr_9406 = "_-C26"
 * @identifier _SafeStr_10026 = "_-w1z"
 */
