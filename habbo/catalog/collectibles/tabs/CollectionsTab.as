package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_222._SafeCls_959;
   import _SafePkg_222._SafeCls_599;
   import _SafePkg_222._SafeCls_880;
   import _SafePkg_309._SafeCls_1172;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectionsNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectionView;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1832;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2014;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1497;
   
   public class CollectionsTab implements _SafeCls_75
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      public static var _SafeStr_8528:Number = 90;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7274:CollectiblesView;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_6628:_SafeCls_5986;
      
      private var _navigationList:IItemListWindow;
      
      private var _renderableItems:Vector.<CollectionsNavigationNodeRenderer>;
      
      private var _SafeStr_9830:_SafeCls_5959;
      
      private var _SafeStr_9028:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6985:CollectionsNavigationNodeRenderer;
      
      private var _SafeStr_7166:CollectionView;
      
      private var _SafeStr_8210:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_2221:Boolean;
      
      private var _SafeStr_9505:_SafeCls_5986;
      
      private var _SafeStr_9423:_SafeCls_5986;
      
      private var _ignoreWalletSelectionEvents:Boolean;
      
      private var _SafeStr_8190:Array = [];
      
      public function CollectionsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_7274 = param1;
         _SafeStr_6677 = param2;
         _SafeStr_6628 = _SafeCls_5986(_SafeStr_7274.window.findChildByName("collectionsContainer"));
         _navigationList = IItemListWindow(_SafeStr_6628.findChildByName("navigationList"));
         _SafeStr_9830 = _navigationList.removeListItem(_navigationList.getListItemByName("item_template"));
         _renderableItems = new Vector.<CollectionsNavigationNodeRenderer>();
         var _loc3_:IItemGridWindow = _SafeStr_6628.findChildByName("itemgrid_collection") as IItemGridWindow;
         _SafeStr_9505 = _loc3_.getGridItemAt(0) as _SafeCls_5986;
         _loc3_.removeGridItems();
         var _loc4_:IItemListWindow = _SafeStr_6628.findChildByName("product_info_list") as IItemListWindow;
         _SafeStr_9423 = _loc4_.getListItemAt(0) as _SafeCls_5986;
         _loc4_.removeListItems();
         setReady(false);
         addMessageEvents();
         if(_SafeStr_7274.walletAddresses)
         {
            initializeWallets(_SafeStr_7274.walletAddresses);
         }
         walletSelection.addEventListener("WE_SELECTED",onWalletSelectAction);
         populateSortOptions();
         sortSelection.addEventListener("WE_SELECTED",onSortSelectAction);
         searchInput.addEventListener("WE_CHANGE",onFilterChangeAction);
         clearSearchButton.addEventListener("WME_CLICK",onClearSearchAction);
         _SafeStr_8210 = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("loading_icon"));
         controller.registerUpdateReceiver(this,1);
      }
      
      private static function sortCollectionsByBonus(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc5_:Array = [];
         for each(var _loc4_ in param1)
         {
            if(_loc4_.canClaimBonus)
            {
               _loc2_.push(_loc4_);
            }
            else if(_loc4_.hasBonusItem && !_loc4_.isBonusSnapshotPassed())
            {
               _loc3_.push(_loc4_);
            }
            else
            {
               _loc5_.push(_loc4_);
            }
         }
         return _loc2_.concat(_loc3_,_loc5_);
      }
      
      private function addMessageEvents() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_599(onNftCollectionsMessage));
         _messageEvents.push(new _SafeCls_959(onBonusClaimResult));
         _messageEvents.push(new _SafeCls_880(onRewardClaimResult));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.addMessageEvent(_loc1_);
         }
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         initializeWallets(param1);
      }
      
      private function initializeWallets(param1:Array) : void
      {
         if(param1.length == 0)
         {
            walletSelection.color = 13421772;
            walletSelection.disable();
            return;
         }
         walletSelection.color = 16777215;
         walletSelection.enable();
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(_loc2_ == _SafeStr_7274.stardustWallet ? "Collector Wallet" : _loc2_);
         }
         walletSelection.populate(_loc3_);
      }
      
      private function populateSortOptions() : void
      {
         var _loc1_:Array = [];
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.default","Default"));
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.progress","Progress"));
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.score","Score"));
         sortSelection.populate(_loc1_);
      }
      
      private function onSortSelectAction(param1:_SafeCls_5966) : void
      {
         var _loc2_:CollectionsNavigationNodeRenderer = null;
         clearNavigationList();
         var _loc3_:Array = [];
         if(sortSelection.selection == 1)
         {
            _loc3_ = sortCollectionsByProgress(_SafeStr_8190);
         }
         else if(sortSelection.selection == 2)
         {
            _loc3_ = sortCollectionsByScore(_SafeStr_8190);
         }
         else
         {
            _loc3_ = sortCollectionsByBonus(_SafeStr_8190);
         }
         for each(var _loc4_ in _loc3_)
         {
            _loc2_ = new CollectionsNavigationNodeRenderer(this,_loc4_);
            _navigationList.addListItem(_loc2_.window);
            _renderableItems.push(_loc2_);
         }
         filterSearchResults();
      }
      
      private function onFilterChangeAction(param1:_SafeCls_5966) : void
      {
         filterSearchResults();
      }
      
      private function filterSearchResults() : void
      {
         var _loc2_:String = null;
         _navigationList.autoArrangeItems = false;
         for each(var _loc1_ in _renderableItems)
         {
            if(searchInput.text.length > 0)
            {
               _loc2_ = _loc1_.nftCollection.collectionName.toLowerCase();
               if(_loc2_.indexOf(searchInput.text) == -1)
               {
                  _loc1_.window.visible = false;
               }
               else
               {
                  _loc1_.window.visible = true;
               }
            }
            else
            {
               _loc1_.window.visible = true;
            }
         }
         _navigationList.autoArrangeItems = true;
         var _loc3_:* = searchInput.text.length > 0;
         setSearchState(_loc3_);
      }
      
      private function setSearchState(param1:Boolean) : void
      {
         searchIcon.visible = param1;
         searchPlaceholder.visible = !param1;
      }
      
      private function onClearSearchAction(param1:WindowMouseEvent) : void
      {
         searchInput.text = "";
         filterSearchResults();
      }
      
      private function onWalletSelectAction(param1:_SafeCls_5966) : void
      {
         if(!_ignoreWalletSelectionEvents)
         {
            _SafeStr_7274.setActiveWalletIndex(walletSelection.selection);
         }
      }
      
      public function set activeWallet(param1:String) : void
      {
         var _loc3_:int = int(_SafeStr_7274.walletAddresses.indexOf(param1));
         if(_loc3_ == -1 && param1 != null)
         {
            _SafeCls_48.log("selected an unavailable wallet");
            return;
         }
         _ignoreWalletSelectionEvents = true;
         walletSelection.selection = _loc3_;
         _ignoreWalletSelectionEvents = false;
         setReady(false);
         requestCollections(param1);
         var _loc2_:String = walletSelection.enumerateSelection()[_loc3_];
         if(_loc2_ && _loc2_.length > 19)
         {
            walletSelection.caption = _loc2_.substring(0,19) + "...";
         }
      }
      
      private function onNftCollectionsMessage(param1:_SafeCls_599) : void
      {
         if(!_SafeStr_9028 || _navigationList.numListItems != 0)
         {
            return;
         }
         _SafeStr_9028 = false;
         var _loc2_:Array = param1.getParser().nftCollections;
         _SafeStr_8190 = _loc2_;
         sortSelection.selection = 0;
         if(_renderableItems.length > 0)
         {
            activateCollection(_renderableItems[0]);
         }
         setReady(true);
         collectionContainer.visible = _renderableItems.length > 0;
      }
      
      private function sortCollectionsByScore(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.collectionScore > 0)
            {
               _loc2_.push(_loc3_);
            }
            else
            {
               _loc4_.push(_loc3_);
            }
         }
         _loc2_.sort(compareByScore);
         return _loc2_.concat(_loc4_);
      }
      
      private function sortCollectionsByProgress(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.progressPercentage > 0)
            {
               _loc2_.push(_loc3_);
            }
            else
            {
               _loc4_.push(_loc3_);
            }
         }
         _loc2_.sort(compareByProgress);
         return _loc2_.concat(_loc4_);
      }
      
      private function compareByProgress(param1:_SafeCls_2014, param2:_SafeCls_2014) : int
      {
         if(param1.progressPercentage >= param2.progressPercentage)
         {
            return -1;
         }
         if(param1.progressPercentage < param2.progressPercentage)
         {
            return 1;
         }
         return 0;
      }
      
      private function compareByScore(param1:_SafeCls_2014, param2:_SafeCls_2014) : int
      {
         if(param1.collectionScore >= param2.collectionScore)
         {
            return -1;
         }
         if(param1.collectionScore < param2.collectionScore)
         {
            return 1;
         }
         return 0;
      }
      
      private function sendClaimNotification(param1:Boolean) : void
      {
         controller.catalog.events.dispatchEvent(new CatalogEvent(param1 ? "COLLECTIBLE_CLAIM_SUCCESS" : "COLLECTIBLES_CLAIM_FAIL"));
      }
      
      public function sendClaimWaitNotification() : void
      {
         controller.catalog.events.dispatchEvent(new CatalogEvent("COLLECTIBLE_CLAIM_WAIT"));
      }
      
      private function onBonusClaimResult(param1:_SafeCls_959) : void
      {
         var _loc2_:_SafeCls_1497 = param1.getParser();
         sendClaimNotification(_loc2_.success);
         if(_SafeStr_7274.activeWallet != _loc2_.walletAddress)
         {
            return;
         }
         var _loc3_:_SafeCls_2014 = getCollectionById(_loc2_.collectionId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.claimBonusFinished(_loc2_.success);
         if(_SafeStr_7166 != null && _SafeStr_7166.nftCollection.collectionId == _loc2_.collectionId)
         {
            _SafeStr_7166.claimingFinished(true,_loc2_.success);
         }
      }
      
      private function onRewardClaimResult(param1:_SafeCls_880) : void
      {
         var _loc2_:_SafeCls_1832 = param1.getParser();
         sendClaimNotification(_loc2_.success);
         if(_SafeStr_7274.activeWallet != _loc2_.walletAddress)
         {
            return;
         }
         var _loc3_:_SafeCls_2014 = getCollectionById(_loc2_.collectionId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.claimRewardFinished(_loc2_.success);
         if(_SafeStr_7166 != null && _SafeStr_7166.nftCollection.collectionId == _loc2_.collectionId)
         {
            _SafeStr_7166.claimingFinished(true,_loc2_.success);
         }
      }
      
      private function getCollectionById(param1:String) : _SafeCls_2014
      {
         var _loc3_:_SafeCls_2014 = null;
         if(_renderableItems == null)
         {
            return null;
         }
         for each(var _loc2_ in _renderableItems)
         {
            _loc3_ = _loc2_.nftCollection;
            if(_loc3_.collectionId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function setReady(param1:Boolean) : void
      {
         loadedContainer.visible = param1;
         loadingContainer.visible = !param1;
         _SafeStr_2221 = param1;
      }
      
      private function requestCollections(param1:String) : void
      {
         clearNavigationList();
         _SafeStr_9028 = true;
         _SafeStr_6677.send(new _SafeCls_1172(param1 == null ? "" : param1));
      }
      
      public function get navigationItemTemplate() : _SafeCls_5959
      {
         return _SafeStr_9830;
      }
      
      public function activateCollection(param1:CollectionsNavigationNodeRenderer) : void
      {
         if(_SafeStr_6985 == param1)
         {
            return;
         }
         if(_SafeStr_6985 != null)
         {
            _SafeStr_6985.deactivate();
         }
         if(_SafeStr_7166 != null)
         {
            _SafeStr_7166.dispose();
         }
         _SafeStr_6985 = param1;
         _SafeStr_7166 = new CollectionView(this,collectionContainer,_SafeStr_6985.nftCollection);
         _SafeStr_6985.activate();
      }
      
      private function get collectionContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("collection_content") as _SafeCls_5986;
      }
      
      private function get loadingContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loading_contents") as _SafeCls_5986;
      }
      
      private function get loadedContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loaded_content") as _SafeCls_5986;
      }
      
      private function clearNavigationList() : void
      {
         _SafeStr_6985 = null;
         _navigationList.removeListItems();
         for each(var _loc1_ in _renderableItems)
         {
            _loc1_.dispose();
         }
         _renderableItems.length = 0;
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_6677 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         controller.removeUpdateReceiver(this);
         clearNavigationList();
         removeMessageEvents();
         if(_SafeStr_6985 != null)
         {
            _SafeStr_6985.dispose();
            _SafeStr_6985 = null;
         }
         super.dispose();
      }
      
      public function get controller() : CollectiblesController
      {
         return _SafeStr_6677;
      }
      
      public function get activeWallet() : String
      {
         return _SafeStr_7274.activeWallet;
      }
      
      public function get gridItemTemplate() : _SafeCls_5986
      {
         return _SafeStr_9505;
      }
      
      public function get productInfoEntryTemplate() : _SafeCls_5986
      {
         return _SafeStr_9423;
      }
      
      private function get walletSelection() : _SafeCls_6144
      {
         return _SafeStr_6628.findChildByName("wallet_selection") as _SafeCls_6144;
      }
      
      private function get sortSelection() : _SafeCls_6144
      {
         return _SafeStr_6628.findChildByName("sort_selection") as _SafeCls_6144;
      }
      
      private function get searchInput() : ITextFieldWindow
      {
         return _SafeStr_6628.findChildByName("search_input") as ITextFieldWindow;
      }
      
      private function get searchPlaceholder() : _SafeCls_5959
      {
         return _SafeStr_6628.findChildByName("search_placeholder") as _SafeCls_5959;
      }
      
      private function get searchIcon() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("search_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get clearSearchButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("search_clear_button") as _SafeCls_5973;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         if(_SafeStr_2221)
         {
            _loc2_ = BG_STAR_ROTATE_SPEED * (param1 / 1000);
            _SafeStr_8210.rotation += _loc2_;
            _SafeStr_8210.rotation %= 360;
            _SafeStr_8210.invalidate();
            if(_SafeStr_7166 != null)
            {
               _SafeStr_7166.updateBonusProgressBar(false,param1);
            }
         }
         else
         {
            _loc2_ = _SafeStr_8528 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_599 = "_-Q1C"
 * @identifier _SafeCls_880 = "_-r"
 * @identifier _SafeCls_959 = "_-22v"
 * @identifier _SafeCls_1172 = "_-D2v"
 * @identifier _SafeCls_1497 = "_-dT"
 * @identifier _SafeCls_1832 = "_-CA"
 * @identifier _SafeCls_2014 = "_-DT"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2221 = "_-II"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_6985 = "_-i1I"
 * @identifier _SafeStr_7166 = "_-K0"
 * @identifier _SafeStr_7274 = "_-PV"
 * @identifier _SafeStr_8190 = "_-y1n"
 * @identifier _SafeStr_8210 = "_-l1o"
 * @identifier _SafeStr_8528 = "_-O2G"
 * @identifier _SafeStr_9028 = "_-aO"
 * @identifier _SafeStr_9423 = "_-Xb"
 * @identifier _SafeStr_9505 = "_-Ao"
 * @identifier _SafeStr_9830 = "_-Z1j"
 */
