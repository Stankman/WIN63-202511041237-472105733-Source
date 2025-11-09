package com.sulake.habbo.catalog.collectibles
{
   import _SafePkg_222._SafeCls_1184;
   import _SafePkg_222._SafeCls_1289;
   import _SafePkg_309._SafeCls_552;
   import _SafePkg_309._SafeCls_819;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.collectibles.tabs.CollectionsTab;
   import com.sulake.habbo.catalog.collectibles.tabs.MintInventoryListTab;
   import com.sulake.habbo.catalog.collectibles.tabs.RewardClaimsTab;
   import com.sulake.habbo.catalog.collectibles.tabs.ShopTab;
   import com.sulake.habbo.catalog.collectibles.tabs.TransferNftsTab;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1560;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1793;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class CollectiblesView implements _SafeCls_47
   {
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      public static const STARDUST_WALLET_DISPLAY_NAME:String = "Collector Wallet";
      
      private static const TAB_COLLECTIONS:String = "top_view_collections_button";
      
      private static const TAB_MINT:String = "top_view_minting_button";
      
      private static const TAB_INFO:String = "top_view_info_button";
      
      private static const TAB_TRANSFER:String = "top_view_transfer_button";
      
      private static const TAB_SHOP:String = "top_view_shop_button";
      
      private static const TAB_REWARDS:String = "top_view_rewards_button";
      
      private static const TAB_COLLECTOR_PROFILE:String = "top_view_profile_button";
      
      private static const TAB_LEVELS:String = "top_view_levels_button";
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2452:CollectiblesController;
      
      private var _window:_SafeCls_5986;
      
      private var _currentTab:String = "top_view_rewards_button";
      
      private var _SafeStr_7123:MintInventoryListTab;
      
      private var _SafeStr_6778:CollectionsTab;
      
      private var _SafeStr_6961:TransferNftsTab;
      
      private var _SafeStr_8599:ShopTab;
      
      private var _SafeStr_7918:RewardClaimsTab;
      
      private var _SafeStr_8942:Boolean = false;
      
      private var _SafeStr_2318:Array = null;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7821:String;
      
      private var _SafeStr_9269:String;
      
      public function CollectiblesView(param1:CollectiblesController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("collectible_view_xml").content),1) as _SafeCls_5986;
         _window.findChildByName("top_view_profile_button").procedure = onTab;
         _window.findChildByName("top_view_collections_button").procedure = onTab;
         _window.findChildByName("top_view_levels_button").procedure = onTab;
         _window.findChildByName("top_view_minting_button").procedure = onTab;
         _window.findChildByName("top_view_info_button").procedure = onTab;
         _window.findChildByName("top_view_transfer_button").procedure = onTab;
         _window.findChildByName("top_view_shop_button").procedure = onTab;
         _window.findChildByName("top_view_rewards_button").procedure = onTab;
         _window.findChildByName("top_view_collections_button").caption = "${collectibles.collections.title}";
         _window.findChildByName("top_view_shop_button").caption = "${collectibles.shop.title}";
         _window.findChildByName("top_view_minting_button").caption = "${shop.minting.title}";
         _window.findChildByName("top_view_transfer_button").caption = "${collectibles.transfer}";
         _window.findChildByName("top_view_info_button").caption = "${collectibles.info.title}";
         _window.findChildByName("top_view_rewards_button").caption = "${collectibles.claim.title}";
         addMessageEvents();
         refresh();
         requestWalletAddresses();
         var _loc6_:Boolean = Boolean(param1.context.configuration.getBoolean("nft.minting.enabled"));
         _window.findChildByName("top_view_minting_button").visible = _loc6_;
         var _loc3_:Boolean = Boolean(param1.context.configuration.getBoolean("collectibles.transfer.enabled"));
         _window.findChildByName("top_view_transfer_button").visible = _loc3_;
         var _loc4_:Boolean = Boolean(param1.context.configuration.getBoolean("nft.shop.enabled"));
         _window.findChildByName("top_view_shop_button").visible = _loc4_;
         levelTitle.caption = param1.localizationManager.getLocalization("collectibles.level").toUpperCase();
         centerTabLayout();
         initWidgets();
         var _loc5_:_SafeCls_5959 = _window.findChildByName("header_button_close");
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onWindowClose);
         }
         infoLink.addEventListener("WE_LINK",onClickHtmlLink);
         infoLink.initializeLinkStyle();
         transferLink.addEventListener("WE_LINK",onClickHtmlLink);
         transferLink.initializeLinkStyle();
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideWindow();
      }
      
      private function hideWindow() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function showWindow() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
      }
      
      private function centerTabLayout() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_5959 = null;
         var _loc4_:ISelectorListWindow = ITabContextWindow(_window.findChildByName("top_view_select_tab_context")).selector;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.numSelectables)
         {
            _loc1_ = _loc4_.getSelectableAt(_loc3_);
            if(_loc1_.visible)
            {
               var _loc2_:int = 0 + _loc1_.width;
            }
            else
            {
               _loc1_.width = 0;
            }
            _loc3_++;
         }
         _loc4_.x = _window.width / 2 - 0 / 2;
         window.findChildByName("tab_bg").visible = 0 > 350;
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_2452)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_1184(onCollectableWalletAddressMessage));
         _messageEvents.push(new _SafeCls_1289(onCollectionsScoreMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_2452.addMessageEvent(_loc1_);
         }
      }
      
      public function updateBalances(param1:_SafeCls_5994) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("emerald_currency_value");
         if(_loc2_)
         {
            _loc2_.caption = "" + param1.emeraldBalance;
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName("silver_currency_value");
         if(_loc3_)
         {
            _loc3_.caption = "" + param1.silverBalance;
         }
         if(_SafeStr_6961)
         {
            _SafeStr_6961.onSilverBalanceUpdated();
         }
      }
      
      private function onCollectionsScoreMessage(param1:_SafeCls_1289) : void
      {
         var _loc3_:* = 0;
         var _loc2_:_SafeCls_1793 = param1.getParser();
         levelValue.caption = String(_loc2_.level);
         scoreValue.caption = String(_loc2_.score);
         hiscoreValue.caption = String(_loc2_.highestScore);
         var _loc4_:int;
         switch(_loc4_ = Math.max(0,(_loc2_.level - 1) / 5))
         {
            case 0:
               _loc3_ = 8162450;
               break;
            case 1:
               _loc3_ = 2529547;
               break;
            case 2:
               _loc3_ = 32234;
               break;
            case 3:
               _loc3_ = 13828339;
               break;
            default:
               _loc3_ = 15571457;
         }
         collectorLevelBg.color = _loc3_;
         collectorLevelBg2.color = _loc3_;
      }
      
      private function onCollectableWalletAddressMessage(param1:_SafeCls_1184) : void
      {
         _SafeStr_8942 = false;
         var _loc2_:_SafeCls_1560 = param1.getParser();
         _SafeStr_2318 = _loc2_.walletAddresses;
         _SafeStr_9269 = _loc2_.stardustWalletAddress;
         if(_SafeStr_6778)
         {
            _SafeStr_6778.onWalletsAddressesUpdated(_SafeStr_2318);
         }
         if(_SafeStr_6961)
         {
            _SafeStr_6961.onWalletsAddressesUpdated(nonStardustWallets);
         }
         if(_SafeStr_7918)
         {
            _SafeStr_7918.onWalletsAddressesUpdated(_SafeStr_2318);
         }
         setActiveWalletIndex(0);
      }
      
      public function get nonStardustWallets() : Array
      {
         if(_SafeStr_2318 == null)
         {
            return null;
         }
         var _loc2_:Array = [];
         for each(var _loc1_ in _SafeStr_2318)
         {
            if(_loc1_ != _SafeStr_9269)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      public function walletsLoaded() : Boolean
      {
         return _SafeStr_2318 != null;
      }
      
      public function setActiveWalletIndex(param1:int) : void
      {
         if(_SafeStr_2318.length > 0 && (param1 < 0 || param1 >= _SafeStr_2318.length || _SafeStr_2318[param1] == _SafeStr_7821))
         {
            return;
         }
         _SafeStr_7821 = _SafeStr_2318.length > 0 ? _SafeStr_2318[param1] : null;
         if(_SafeStr_6778)
         {
            _SafeStr_6778.activeWallet = _SafeStr_7821;
         }
         if(_SafeStr_7123)
         {
            _SafeStr_7123.activeWallet = _SafeStr_7821;
         }
         if(_SafeStr_7821 != null)
         {
            _SafeStr_2452.send(new _SafeCls_819(_SafeStr_7821));
         }
      }
      
      private function requestWalletAddresses() : void
      {
         if(_SafeStr_8942)
         {
            return;
         }
         _SafeStr_8942 = true;
         _SafeStr_2452.send(new _SafeCls_552());
      }
      
      public function get walletAddresses() : Array
      {
         return _SafeStr_2318;
      }
      
      private function refresh() : void
      {
         var _loc1_:ITabContextWindow = ITabContextWindow(_window.findChildByName("top_view_select_tab_context"));
         _loc1_.selector.setSelected(ISelectableWindow(_window.findChildByName(_currentTab)));
         hideAllTabContainers();
         switch(_currentTab)
         {
            case "top_view_profile_button":
               _window.findChildByName("collectorProfileContainer").visible = true;
               break;
            case "top_view_collections_button":
               _window.findChildByName("collectionsContainer").visible = true;
               if(!_SafeStr_6778)
               {
                  _SafeStr_6778 = new CollectionsTab(this,_SafeStr_2452);
               }
               break;
            case "top_view_levels_button":
               _window.findChildByName("levelsContainer").visible = true;
               break;
            case "top_view_minting_button":
               _window.findChildByName("mintingContainer").visible = true;
               if(!_SafeStr_7123)
               {
                  _SafeStr_7123 = new MintInventoryListTab(this,_SafeStr_2452);
               }
               break;
            case "top_view_transfer_button":
               _window.findChildByName("transferContainer").visible = true;
               if(!_SafeStr_6961)
               {
                  _SafeStr_6961 = new TransferNftsTab(this,_SafeStr_2452);
               }
               break;
            case "top_view_info_button":
               _window.findChildByName("infoContainer").visible = true;
               break;
            case "top_view_shop_button":
               _window.findChildByName("shopContainer").visible = true;
               if(!_SafeStr_8599)
               {
                  _SafeStr_8599 = new ShopTab(this,_SafeStr_2452);
               }
               break;
            case "top_view_rewards_button":
               _window.findChildByName("rewardsContainer").visible = true;
               if(!_SafeStr_7918)
               {
                  _SafeStr_7918 = new RewardClaimsTab(this,_SafeStr_2452);
               }
         }
      }
      
      private function initWidgets() : void
      {
         if(!_SafeStr_6778)
         {
            _SafeStr_6778 = new CollectionsTab(this,_SafeStr_2452);
         }
         if(!_SafeStr_7123)
         {
            _SafeStr_7123 = new MintInventoryListTab(this,_SafeStr_2452);
         }
         if(!_SafeStr_6961)
         {
            _SafeStr_6961 = new TransferNftsTab(this,_SafeStr_2452);
         }
         if(!_SafeStr_8599)
         {
            _SafeStr_8599 = new ShopTab(this,_SafeStr_2452);
         }
         if(!_SafeStr_7918)
         {
            _SafeStr_7918 = new RewardClaimsTab(this,_SafeStr_2452);
         }
      }
      
      public function get activeWallet() : String
      {
         return _SafeStr_7821;
      }
      
      private function hideAllTabContainers() : void
      {
         _window.findChildByName("collectorProfileContainer").visible = false;
         _window.findChildByName("collectionsContainer").visible = false;
         _window.findChildByName("levelsContainer").visible = false;
         _window.findChildByName("mintingContainer").visible = false;
         _window.findChildByName("transferContainer").visible = false;
         _window.findChildByName("infoContainer").visible = false;
         _window.findChildByName("shopContainer").visible = false;
         _window.findChildByName("rewardsContainer").visible = false;
      }
      
      private function onTab(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _currentTab = param2.name;
         refresh();
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function onClickHtmlLink(param1:_SafeCls_5966) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_2452 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_2452.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function get stardustWallet() : String
      {
         return _SafeStr_9269;
      }
      
      public function dispose() : void
      {
         removeMessageEvents();
         if(_SafeStr_6778)
         {
            _SafeStr_6778.dispose();
            _SafeStr_6778 = null;
         }
         if(_SafeStr_7123)
         {
            _SafeStr_7123.dispose();
            _SafeStr_7123 = null;
         }
         if(_SafeStr_6961)
         {
            _SafeStr_6961.dispose();
            _SafeStr_6961 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get mintInventoryListWidget() : MintInventoryListTab
      {
         return _SafeStr_7123;
      }
      
      public function get transferWidget() : TransferNftsTab
      {
         return _SafeStr_6961;
      }
      
      public function get collectionsWidget() : CollectionsTab
      {
         return _SafeStr_6778;
      }
      
      private function get scoreValue() : ITextWindow
      {
         return _window.findChildByName("current_score_value") as ITextWindow;
      }
      
      private function get hiscoreValue() : ITextWindow
      {
         return _window.findChildByName("current_hiscore_value") as ITextWindow;
      }
      
      private function get levelValue() : ITextWindow
      {
         return _window.findChildByName("collector_level") as ITextWindow;
      }
      
      private function get levelTitle() : ITextWindow
      {
         return _window.findChildByName("level_title") as ITextWindow;
      }
      
      private function get collectorLevelBg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("collector_level_bg") as IStaticBitmapWrapperWindow;
      }
      
      private function get collectorLevelBg2() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("collector_level_bg2") as IStaticBitmapWrapperWindow;
      }
      
      private function get infoLink() : _SafeCls_6022
      {
         return _window.findChildByName("info_desc") as _SafeCls_6022;
      }
      
      private function get transferLink() : _SafeCls_6022
      {
         return _window.findChildByName("transfer_desc") as _SafeCls_6022;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_552 = "_-a1k"
 * @identifier _SafeCls_819 = "_-u1L"
 * @identifier _SafeCls_1184 = "_-62v"
 * @identifier _SafeCls_1289 = "_-915"
 * @identifier _SafeCls_1560 = "_-B2v"
 * @identifier _SafeCls_1793 = "_-r4"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2318 = "_-Zu"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6778 = "_-j1p"
 * @identifier _SafeStr_6961 = "_-a1j"
 * @identifier _SafeStr_7123 = "_-F5"
 * @identifier _SafeStr_7821 = "_-fd"
 * @identifier _SafeStr_7918 = "_-ad"
 * @identifier _SafeStr_8599 = "_-b3"
 * @identifier _SafeStr_8942 = "_-32P"
 * @identifier _SafeStr_9269 = "_-I1l"
 */
