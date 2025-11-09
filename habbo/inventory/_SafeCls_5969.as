package com.sulake.habbo.inventory
{
   import _SafePkg_1726._SafeCls_1725;
   import _SafePkg_1726._SafeCls_1779;
   import _SafePkg_1726._SafeCls_1752;
   import _SafePkg_629._SafeCls_1329;
   import _SafePkg_1359._SafeCls_1709;
   import _SafePkg_1359._SafeCls_1387;
   import _SafePkg_1359._SafeCls_1537;
   import _SafePkg_1359._SafeCls_1358;
   import _SafePkg_168._SafeCls_853;
   import _SafePkg_879._SafeCls_878;
   import _SafePkg_879._SafeCls_997;
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_162._SafeCls_1041;
   import _SafePkg_194._SafeCls_267;
   import _SafePkg_194._SafeCls_756;
   import _SafePkg_194._SafeCls_436;
   import _SafePkg_194._SafeCls_1067;
   import _SafePkg_194._SafeCls_2027;
   import _SafePkg_194._SafeCls_695;
   import _SafePkg_194._SafeCls_375;
   import _SafePkg_194._SafeCls_556;
   import _SafePkg_194._SafeCls_1211;
   import _SafePkg_194._SafeCls_483;
   import _SafePkg_194._SafeCls_702;
   import _SafePkg_194._SafeCls_527;
   import _SafePkg_194._SafeCls_886;
   import _SafePkg_1432._SafeCls_1503;
   import _SafePkg_1432._SafeCls_1441;
   import _SafePkg_1432._SafeCls_1431;
   import _SafePkg_1432._SafeCls_1966;
   import _SafePkg_1348._SafeCls_1347;
   import _SafePkg_1348._SafeCls_1828;
   import _SafePkg_1348._SafeCls_1750;
   import _SafePkg_1348._SafeCls_1919;
   import _SafePkg_361._SafeCls_762;
   import _SafePkg_361._SafeCls_757;
   import _SafePkg_361._SafeCls_360;
   import _SafePkg_336._SafeCls_1287;
   import _SafePkg_336._SafeCls_2011;
   import _SafePkg_336._SafeCls_1328;
   import _SafePkg_336._SafeCls_455;
   import _SafePkg_336._SafeCls_353;
   import _SafePkg_1357._SafeCls_1651;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_689._SafeCls_688;
   import _SafePkg_689._SafeCls_797;
   import _SafePkg_689._SafeCls_1226;
   import _SafePkg_1398._SafeCls_1552;
   import _SafePkg_1344._SafeCls_1626;
   import _SafePkg_1344._SafeCls_1865;
   import _SafePkg_1344._SafeCls_1462;
   import _SafePkg_1344._SafeCls_1715;
   import _SafePkg_1344._SafeCls_1354;
   import _SafePkg_1344._SafeCls_1814;
   import _SafePkg_1344._SafeCls_1720;
   import _SafePkg_1344._SafeCls_1864;
   import _SafePkg_1344._SafeCls_1343;
   import _SafePkg_1344._SafeCls_1637;
   import _SafePkg_1508._SafeCls_1507;
   import _SafePkg_1508._SafeCls_1801;
   import _SafePkg_1508._SafeCls_1666;
   import _SafePkg_1508._SafeCls_1928;
   import _SafePkg_1508._SafeCls_1861;
   import _SafePkg_188._SafeCls_394;
   import _SafePkg_188._SafeCls_378;
   import _SafePkg_188._SafeCls_774;
   import _SafePkg_188._SafeCls_900;
   import _SafePkg_355._SafeCls_354;
   import _SafePkg_355._SafeCls_1098;
   import _SafePkg_355._SafeCls_1146;
   import _SafePkg_355._SafeCls_585;
   import _SafePkg_1732._SafeCls_1731;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_172._SafeCls_1325;
   import _SafePkg_548._SafeCls_1288;
   import _SafePkg_1391._SafeCls_1461;
   import _SafePkg_1391._SafeCls_1489;
   import _SafePkg_1391._SafeCls_1826;
   import _SafePkg_318._SafeCls_317;
   import _SafePkg_318._SafeCls_602;
   import _SafePkg_318._SafeCls_2031;
   import _SafePkg_318._SafeCls_677;
   import _SafePkg_318._SafeCls_390;
   import _SafePkg_318._SafeCls_519;
   import _SafePkg_318._SafeCls_470;
   import _SafePkg_1361._SafeCls_1853;
   import _SafePkg_1413._SafeCls_2029;
   import _SafePkg_1413._SafeCls_1742;
   import _SafePkg_1413._SafeCls_1412;
   import _SafePkg_232._SafeCls_292;
   import _SafePkg_174._SafeCls_1248;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.badges.BadgesModel;
   import com.sulake.habbo.inventory.bots.BotsModel;
   import com.sulake.habbo.inventory.collectibles.CollectibleGroupedItem;
   import com.sulake.habbo.inventory.collectibles.CollectiblesModel;
   import com.sulake.habbo.inventory.effects.Effect;
   import com.sulake.habbo.inventory.effects.EffectsModel;
   import com.sulake.habbo.inventory.events.HabboInventoryFurniListParsedEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.marketplace.MarketplaceModel;
   import com.sulake.habbo.inventory.pets.PetsModel;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969
   {
      
      private static const GROUPED_FURNI_TYPE:String = "credit_groupitem_type_id";
      
      private var _inventory:HabboInventory;
      
      private var _com:_SafeCls_59;
      
      private var _SafeStr_8344:Vector.<_SafeCls_58>;
      
      private var _SafeStr_8534:Vector.<_SafeCls_58>;
      
      private var _SafeStr_10294:Vector.<_SafeCls_58>;
      
      private var _SafeStr_8348:Vector.<_SafeCls_58>;
      
      private var _SafeStr_6737:int;
      
      public function _SafeCls_5969(param1:HabboInventory)
      {
         super();
         _inventory = param1;
         _com = _inventory.communication;
         _com.addHabboConnectionMessageEvent(new _SafeCls_470(onFurniListInvalidate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1098(onMarketplaceMakeOfferResult));
         _com.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
         _com.addHabboConnectionMessageEvent(new _SafeCls_797(onBadgePointLimits));
         _com.addHabboConnectionMessageEvent(new _SafeCls_436(onTradingAccepted,_SafeCls_1814));
         _com.addHabboConnectionMessageEvent(new _SafeCls_774(onPets));
         _com.addHabboConnectionMessageEvent(new _SafeCls_292(onAchievementReceived));
         _com.addHabboConnectionMessageEvent(new _SafeCls_483(onTradingYouAreNotAllowed,_SafeCls_1865));
         _com.addHabboConnectionMessageEvent(new _SafeCls_354(onMarketplaceConfiguration));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1269(onClubStatus));
         _com.addHabboConnectionMessageEvent(new _SafeCls_390(onPostItPlaced));
         _com.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
         _com.addHabboConnectionMessageEvent(new _SafeCls_585(onMarketplaceItemStats));
         _com.addHabboConnectionMessageEvent(new _SafeCls_375(onTradingOtherNotAllowed,_SafeCls_1864));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1067(onTradingItemList,_SafeCls_1637));
         _com.addHabboConnectionMessageEvent(new _SafeCls_677(onFurniListRemoveMultiple));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1041(onUserBadges));
         _com.addHabboConnectionMessageEvent(new _SafeCls_853(onNotEnoughCredits));
         _com.addHabboConnectionMessageEvent(new _SafeCls_900(onPetRemoved));
         _com.addHabboConnectionMessageEvent(new _SafeCls_519(onFurnitureAddOrUpdate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_353(onAvatarEffectAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_527(onTradeSilverFee));
         _com.addHabboConnectionMessageEvent(new _SafeCls_394(onPetAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_556(onTradingNotOpen,_SafeCls_1462));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1328(onAvatarEffectActivated));
         _com.addHabboConnectionMessageEvent(new _SafeCls_702(onTradingCompleted,_SafeCls_1354));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1226(onBadgeReceived));
         _com.addHabboConnectionMessageEvent(new _SafeCls_317(onFurniList));
         _com.addHabboConnectionMessageEvent(new _SafeCls_267(onTradingConfirmation,_SafeCls_1626));
         _com.addHabboConnectionMessageEvent(new _SafeCls_762(onBotAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_688(onBadges));
         _com.addHabboConnectionMessageEvent(new _SafeCls_878(onCollectibles));
         _com.addHabboConnectionMessageEvent(new _SafeCls_695(onTradingClose,_SafeCls_1343));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1329(onAchievementsScore));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1211(onTradingOpen,_SafeCls_1720));
         _com.addHabboConnectionMessageEvent(new _SafeCls_756(onTradeSilverSet));
         _com.addHabboConnectionMessageEvent(new _SafeCls_378(onGoToBreedingNestFailure));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1325(onRoomLeft));
         _com.addHabboConnectionMessageEvent(new _SafeCls_455(onAvatarEffectExpired));
         _com.addHabboConnectionMessageEvent(new _SafeCls_757(onBots));
         _com.addHabboConnectionMessageEvent(new _SafeCls_997(onTradeNfts));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1288(onFigureSetIds));
         _com.addHabboConnectionMessageEvent(new _SafeCls_360(onBotRemoved));
         _com.addHabboConnectionMessageEvent(new _SafeCls_886(onTradingOpenFailed,_SafeCls_1715));
         _com.addHabboConnectionMessageEvent(new _SafeCls_602(onFurniListRemove));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1146(onMarketplaceCanMakeOfferResult));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1248(onFlatAccessDenied));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1287(onAvatarEffects));
         _com.addHabboConnectionMessageEvent(new _SafeCls_816(onRoomLeft));
      }
      
      public function dispose() : void
      {
         _inventory = null;
         _com = null;
      }
      
      public function onFurniList(param1:_SafeCls_317) : void
      {
         var _loc4_:_SafeCls_1861 = param1.getParser();
         if(_loc4_ == null)
         {
            return;
         }
         if(!_inventory.isMainViewInitialized)
         {
            _inventory.initializeFurniturePage();
         }
         var _loc2_:FurniModel = _inventory.furniModel;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_8534 == null)
         {
            _SafeStr_8534 = new Vector.<_SafeCls_58>(_loc4_.totalFragments,true);
         }
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         _loc5_.concatenate(_loc4_.furniFragment);
         var _loc3_:_SafeCls_58 = addMessageFragment(_loc5_,_loc4_.totalFragments,_loc4_.fragmentNo,_SafeStr_8534);
         if(!_loc3_)
         {
            return;
         }
         _loc2_.insertFurniture(_loc3_);
         _SafeStr_8534 = null;
         _inventory.events.dispatchEvent(new HabboInventoryFurniListParsedEvent("furni"));
      }
      
      public function onFurnitureAddOrUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:FurnitureItem = null;
         var _loc5_:GroupItem = null;
         var _loc3_:_SafeCls_1801 = (param1 as _SafeCls_519).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc7_:FurniModel = _inventory.furniModel;
         if(_loc7_ == null || !_loc7_.isListInited())
         {
            return;
         }
         var _loc6_:Vector.<_SafeCls_2031> = _loc3_.getFurni();
         for each(var _loc4_ in _loc6_)
         {
            _loc5_ = _loc7_.getItemWithStripId(_loc4_.itemId);
            if(_loc5_)
            {
               _loc2_ = _loc5_.getItem(_loc4_.itemId);
               if(_loc2_)
               {
                  _loc2_.update(_loc4_);
                  _loc5_.hasUnseenItems = true;
               }
            }
            else
            {
               _loc2_ = new FurnitureItem(_loc4_);
               _loc7_.addOrUpdateItem(_loc2_,false);
            }
         }
         _loc7_.setViewToState();
         _loc7_.updateView();
      }
      
      public function onFurniListRemove(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1928 = (param1 as _SafeCls_602).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc5_:FurniModel = _inventory.furniModel;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.stripId;
         var _loc3_:GroupItem = _loc5_.removeFurni(_loc4_);
         if(_loc3_)
         {
            _loc5_.resetUnseenItems();
         }
      }
      
      public function onFurniListRemoveMultiple(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1666 = (param1 as _SafeCls_677).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:FurniModel = _inventory.furniModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:Boolean = _loc4_.removeFurnis(_loc2_.stripIds);
         if(_loc3_)
         {
            _loc4_.resetUnseenItems();
         }
      }
      
      public function onFurniListInvalidate(param1:IMessageEvent) : void
      {
         _inventory.setInventoryCategoryInit("furni",false);
         _inventory.setInventoryCategoryInit("rentables",false);
      }
      
      public function onPostItPlaced(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1507 = (param1 as _SafeCls_390).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.id;
         var _loc5_:int = _loc2_.itemsLeft;
         _loc3_.updatePostItCount(_loc4_,_loc5_);
      }
      
      public function onAvatarEffects(param1:IMessageEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:_SafeCls_2011 = null;
         var _loc7_:Effect = null;
         if(_inventory == null)
         {
            return;
         }
         var _loc6_:EffectsModel = _inventory.effectsModel;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1709 = (param1 as _SafeCls_1287).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:Array = _loc3_.effects;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_] as _SafeCls_2011;
            _loc7_ = new Effect();
            _loc7_.type = _loc4_.type;
            _loc7_.subType = _loc4_.subType;
            _loc7_.duration = _loc4_.duration;
            _loc7_.isPermanent = _loc4_.isPermanent;
            _loc7_.amountInInventory = _loc4_.inactiveEffectsInInventory;
            if(_loc4_.secondsLeftIfActive >= 0)
            {
               _loc7_.isActive = true;
               _loc7_.secondsLeft = _loc4_.secondsLeftIfActive;
               _loc7_.amountInInventory++;
            }
            else if(_loc4_.secondsLeftIfActive == -1)
            {
               _loc7_.isActive = false;
               _loc7_.secondsLeft = _loc4_.duration;
            }
            _loc6_.addEffect(_loc7_,false);
            _loc5_++;
         }
         _inventory.setInventoryCategoryInit("effects");
         _loc6_.refreshViews();
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectAdded(param1:IMessageEvent) : void
      {
         var _loc5_:EffectsModel = _inventory.effectsModel;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1537 = (param1 as _SafeCls_353).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc7_:int = _loc2_.type;
         var _loc6_:int = _loc2_.subType;
         var _loc8_:int = _loc2_.duration;
         var _loc3_:Boolean = _loc2_.isPermanent;
         var _loc4_:Effect = new Effect();
         _loc4_.type = _loc7_;
         _loc4_.subType = _loc6_;
         _loc4_.duration = _loc8_;
         _loc4_.isPermanent = _loc3_;
         _loc4_.secondsLeft = _loc8_;
         _loc5_.addEffect(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectActivated(param1:IMessageEvent) : void
      {
         var _loc3_:EffectsModel = _inventory.effectsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1358 = (param1 as _SafeCls_1328).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.type;
         _loc3_.setEffectActivated(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectExpired(param1:IMessageEvent) : void
      {
         var _loc3_:EffectsModel = _inventory.effectsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1387 = (param1 as _SafeCls_455).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.type;
         _loc3_.setEffectExpired(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onClubStatus(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1651 = (param1 as _SafeCls_1269).getParser();
         if(_loc2_.productName == "habbo_club" || _loc2_.productName == "club_habbo")
         {
            _inventory.setClubStatus(_loc2_.periodsSubscribedAhead,_loc2_.daysToPeriodEnd,_loc2_.hasEverBeenMember,_loc2_.isVIP,_loc2_.responseType == 3,_loc2_.responseType == 4,_loc2_.minutesUntilExpiration,_loc2_.minutesSinceLastModified);
            _inventory.events.dispatchEvent(new HabboInventoryHabboClubEvent());
         }
      }
      
      public function onBadges(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1441 = (param1 as _SafeCls_688).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:BadgesModel = _inventory.badgesModel;
         if(_loc4_ == null)
         {
            return;
         }
         if(_SafeStr_8348 == null)
         {
            _SafeStr_6737 = getTimer();
            _SafeStr_8348 = new Vector.<_SafeCls_58>(_loc3_.totalFragments,true);
         }
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         _loc5_.concatenate(_loc3_.currentFragment);
         var _loc2_:_SafeCls_58 = addMessageFragment(_loc5_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_8348);
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_8348 = null;
         var _loc6_:int = getTimer() - _SafeStr_6737;
         _SafeStr_6737 = 0;
         _SafeCls_48.log("Parsing badges took: " + _loc6_ + "ms");
         _SafeStr_6737 = getTimer();
         _loc4_.initBadges(_loc2_);
         _loc6_ = getTimer() - _SafeStr_6737;
         _SafeStr_6737 = 0;
         _SafeCls_48.log("Initializing badges took: " + _loc6_ + "ms");
         _loc4_.updateView();
         _inventory.setInventoryCategoryInit("badges");
      }
      
      public function onCollectibles(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1412 = (param1 as _SafeCls_878).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc2_ in _loc3_.items)
         {
            _loc5_.add(_loc2_.assetId,_loc2_);
         }
         _loc4_.initCollectibles(_loc5_);
      }
      
      public function onTradeNfts(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1742 = (param1 as _SafeCls_997).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_58 = parseNftTradeMap(_loc2_.myItems,_loc4_);
         var _loc5_:_SafeCls_58 = parseNftTradeMap(_loc2_.theirItems,_loc4_);
         var _loc6_:TradingModel = _inventory.tradingModel;
         if(_loc6_ == null)
         {
            return;
         }
         _loc6_.updateNftItems(_loc3_,_loc5_,_loc2_.myItems.length,_loc2_.theirItems.length);
      }
      
      public function parseNftTradeMap(param1:Vector.<_SafeCls_2029>, param2:CollectiblesModel) : _SafeCls_58
      {
         var _loc6_:String = null;
         var _loc7_:CollectibleGroupedItem = null;
         var _loc4_:* = undefined;
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc3_ in param1)
         {
            _loc6_ = _loc3_.productCode;
            _loc7_ = _loc5_.getValue(_loc6_);
            if(_loc7_ == null)
            {
               _loc4_ = new Vector.<Number>();
               _loc4_.push(_loc3_.assetId);
               _loc7_ = new CollectibleGroupedItem(_loc3_,_loc4_,param2);
               _loc5_.add(_loc6_,_loc7_);
               _loc7_.initializeImage();
            }
            else
            {
               _loc7_.addAssetId(_loc3_.assetId);
            }
         }
         return _loc5_;
      }
      
      public function onBadgePointLimits(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1503 = (param1 as _SafeCls_797).getParser();
         for each(var _loc3_ in _loc2_.data)
         {
            _inventory.localization.setBadgePointLimit(_loc3_.badgeId,_loc3_.limit);
         }
      }
      
      public function onUserBadges(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1041 = param1 as _SafeCls_1041;
         if(_loc3_.userId != _inventory.sessionData.userId)
         {
            return;
         }
         var _loc4_:BadgesModel = _inventory.badgesModel;
         if(_loc4_ == null)
         {
            return;
         }
         _SafeStr_6737 = getTimer();
         for each(var _loc2_ in _loc3_.badges)
         {
            _loc4_.updateBadge(_loc2_,true);
         }
         var _loc5_:int = getTimer() - _SafeStr_6737;
         _SafeStr_6737 = 0;
         _SafeCls_48.log("Updating badges " + _loc3_.badges.length + "took: " + _loc5_ + "ms");
         _SafeStr_6737 = getTimer();
         _loc4_.updateView();
         _loc5_ = getTimer() - _SafeStr_6737;
         _SafeStr_6737 = 0;
         _SafeCls_48.log("Updating badge view took: " + _loc5_ + "ms");
      }
      
      public function onAchievementReceived(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_292 = param1 as _SafeCls_292;
         var _loc3_:_SafeCls_1552 = _loc4_.getParser();
         var _loc2_:BadgesModel = _inventory.badgesModel;
         if(_loc2_ != null)
         {
            _loc2_.updateBadge(_loc3_.data.badgeCode,false,_loc3_.data.badgeId);
            _loc2_.removeBadge(_loc3_.data.removedBadgeCode);
            _loc2_.updateView();
         }
      }
      
      public function onBadgeReceived(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1431 = _SafeCls_1226(param1).getParser();
         var _loc2_:BadgesModel = _inventory.badgesModel;
         if(_loc2_ != null)
         {
            _loc2_.updateBadge(_loc3_.badgeCode,false,_loc3_.badgeId);
            _loc2_.updateView();
         }
      }
      
      public function onAchievementsScore(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1329 = param1 as _SafeCls_1329;
         var _loc3_:_SafeCls_1731 = _loc2_.getParser() as _SafeCls_1731;
         if(_loc3_ == null)
         {
            return;
         }
         _inventory.localization.registerParameter("achievements_score_description","score",_loc3_.score.toString());
      }
      
      private function onTradingOpen(param1:IMessageEvent) : void
      {
         var _loc13_:* = 0;
         if(!_inventory)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - inventory is null!");
            return;
         }
         var _loc2_:ISessionDataManager = _inventory.sessionData;
         var _loc16_:IRoomSession = _inventory.roomSession;
         if(!_loc2_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - sessionData not available!");
            return;
         }
         if(!_loc16_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - roomSession not available!");
            return;
         }
         _inventory.toggleInventorySubPage("trading");
         var _loc5_:_SafeCls_1211 = param1 as _SafeCls_1211;
         if(!_loc5_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","event is of unknown type:" + param1 + "!");
            return;
         }
         var _loc8_:* = _loc5_.userID;
         var _loc3_:_SafeCls_6113 = _loc16_.userDataManager.getUserData(_loc8_);
         if(!_loc3_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - failed to retrieve own user data!");
            return;
         }
         var _loc6_:* = _loc3_.name;
         var _loc4_:* = _loc5_.userCanTrade > 0;
         var _loc14_:* = _loc5_.otherUserID;
         var _loc15_:_SafeCls_6113 = _loc16_.userDataManager.getUserData(_loc14_);
         if(!_loc15_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - failed to retrieve other user data!");
            return;
         }
         var _loc11_:* = _loc15_.name;
         var _loc10_:* = _loc5_.otherUserCanTrade > 0;
         if(_loc14_ == _loc2_.userId)
         {
            _loc13_ = _loc8_;
            var _loc9_:* = _loc6_;
            var _loc7_:* = _loc4_;
            _loc8_ = _loc14_;
            _loc6_ = _loc11_;
            _loc4_ = _loc10_;
            _loc14_ = _loc13_;
            _loc11_ = _loc9_;
            _loc10_ = _loc7_;
         }
         var _loc12_:TradingModel = _inventory.tradingModel;
         if(_loc12_ != null)
         {
            _loc12_.startTrading(_loc8_,_loc6_,_loc4_,_loc14_,_loc11_,_loc10_);
         }
      }
      
      private function onTradingOpenFailed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingClose(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingCompleted(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingAccepted(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradeSilverFee(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradeSilverSet(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingConfirmation(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingItemList(param1:IMessageEvent) : void
      {
         var _loc8_:GroupItem = null;
         var _loc2_:_SafeCls_1067 = param1 as _SafeCls_1067;
         var _loc4_:_SafeCls_58 = new _SafeCls_58();
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         var _loc6_:int = _inventory.sessionData.userId;
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return;
         }
         if(_inventory.getBoolean("trading.warning.enabled") && _loc2_.secondUserNumCredits > 0)
         {
            _loc8_ = _inventory.furniModel.createCreditGroupItem(_loc2_.secondUserNumCredits);
            _loc5_.add("credit_groupitem_type_id",_loc8_);
         }
         populateItemGroups(_loc2_.firstUserItemArray,_loc4_,_loc2_.firstUserID == _loc6_);
         populateItemGroups(_loc2_.secondUserItemArray,_loc5_,_loc2_.secondUserID == _loc6_);
         var _loc7_:TradingModel = _inventory.tradingModel;
         if(_loc7_ != null)
         {
            _loc7_.updateItemGroupMaps(_loc2_,_loc4_,_loc5_);
         }
      }
      
      private function populateItemGroups(param1:Array, param2:_SafeCls_58, param3:Boolean) : void
      {
         var _loc9_:GroupItem = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc4_:_SafeCls_2027 = null;
         var _loc6_:int = 0;
         var _loc10_:uint = param1.length;
         _loc6_ = 0;
         while(_loc6_ < _loc10_)
         {
            _loc4_ = param1[_loc6_] as _SafeCls_2027;
            _loc7_ = _loc4_.itemTypeId;
            _loc8_ = _loc4_.category;
            _loc5_ = _loc4_.itemType + String(_loc7_);
            if(!_loc4_.isGroupable || isFurniExternalImage(_loc4_.itemTypeId))
            {
               _loc5_ = "itemid" + _loc4_.itemId;
            }
            if(_loc4_.category == 6)
            {
               _loc5_ = String(_loc7_) + "poster" + _loc4_.stuffData.getLegacyString();
            }
            else if(_loc4_.category == 17)
            {
               _loc5_ = TradingModel.getGuildFurniType(_loc7_,_loc4_.stuffData);
            }
            _loc9_ = _loc4_.isGroupable && !isFurniExternalImage(_loc4_.itemTypeId) ? param2.getValue(_loc5_) as GroupItem : null;
            if(_loc9_ == null)
            {
               _loc9_ = _inventory.furniModel.createGroupItem(_loc7_,_loc8_,_loc4_.stuffData);
               param2.add(_loc5_,_loc9_);
            }
            _loc9_.push(new FurnitureItem(_loc4_));
            _loc6_++;
         }
      }
      
      private function isFurniExternalImage(param1:int) : Boolean
      {
         var _loc2_:_SafeCls_5982 = _inventory.getFurnitureData(param1,"i");
         return _loc2_ && _loc2_.isExternalImageType;
      }
      
      private function onTradingNotOpen(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingOtherNotAllowed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingYouAreNotAllowed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onRoomLeft(param1:IMessageEvent) : void
      {
         _inventory.closeView();
         _inventory.furniModel.roomLeft();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1853 = (param1 as _SafeCls_1248).getParser();
         if(_inventory.sessionData == null || _loc2_.userName != _inventory.sessionData.userName)
         {
            return;
         }
         _inventory.closeView();
         _inventory.furniModel.roomLeft();
      }
      
      private function onPets(param1:_SafeCls_774) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc4_:PetsModel = _inventory.petsModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1489 = param1.getParser();
         if(_SafeStr_8344 == null)
         {
            _SafeStr_8344 = new Vector.<_SafeCls_58>(_loc3_.totalFragments,true);
         }
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         _loc5_.concatenate(_loc3_.petListFragment);
         var _loc2_:_SafeCls_58 = addMessageFragment(_loc5_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_8344);
         if(!_loc2_)
         {
            return;
         }
         _inventory.petsModel.updatePets(_loc2_);
         _SafeStr_8344 = null;
      }
      
      private function onPetAdded(param1:_SafeCls_394) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:PetsModel = _inventory.petsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1461 = param1.getParser();
         _loc3_.addPet(_loc2_.pet);
         if(_loc2_.openInventory())
         {
         }
      }
      
      private function onGoToBreedingNestFailure(param1:_SafeCls_378) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc2_:String = "${gotobreedingnestfailure.getnest}";
         var _loc3_:Function = getNest;
         if(param1.getParser().reason == 6)
         {
            _loc2_ = "${gotobreedingnestfailure.getfood}";
            _loc3_ = getFood;
         }
         _inventory.windowManager.simpleAlert("${gotobreedingnestfailure.caption}","${gotobreedingnestfailure.subtitle}","${gotobreedingnestfailure.message." + param1.getParser().reason + "}",_loc2_,"",null,null,_loc3_);
      }
      
      private function getNest() : void
      {
         var _loc1_:String = _inventory.getProperty("gotobreedingnestfailure.catalogpage.nests");
         _inventory.catalog.openCatalogPage(_loc1_);
      }
      
      private function getFood() : void
      {
         var _loc1_:String = _inventory.getProperty("gotobreedingnestfailure.catalogpage.food");
         _inventory.catalog.openCatalogPage(_loc1_);
      }
      
      private function onPetRemoved(param1:_SafeCls_900) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:PetsModel = _inventory.petsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1826 = param1.getParser();
         _loc3_.removePet(_loc2_.petId);
      }
      
      private function onBots(param1:_SafeCls_757) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1779 = param1.getParser();
         _loc3_.updateItems(_loc2_.items);
         _inventory.setInventoryCategoryInit("bots");
         _loc3_.setListInitialized();
      }
      
      private function onBotRemoved(param1:_SafeCls_360) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1725 = param1.getParser();
         _loc3_.removeItem(_loc2_.itemId);
      }
      
      private function onBotAdded(param1:_SafeCls_762) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.items.length >= _inventory.botsMax)
         {
            return;
         }
         var _loc2_:_SafeCls_1752 = param1.getParser();
         _loc3_.addItem(_loc2_.item);
      }
      
      private function onMarketplaceConfiguration(param1:_SafeCls_354) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc4_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1750 = param1.getParser();
         _loc4_.isEnabled = _loc3_.isEnabled;
         _loc4_.commission = _loc3_.commission;
         _loc4_.tokenBatchPrice = _loc3_.tokenBatchPrice;
         _loc4_.tokenBatchSize = _loc3_.tokenBatchSize;
         _loc4_.offerMinPrice = _loc3_.offerMinPrice;
         _loc4_.offerMaxPrice = _loc3_.offerMaxPrice;
         _loc4_.expirationHours = _loc3_.expirationHours;
         _loc4_.averagePricePeriod = _loc3_.averagePricePeriod;
         _loc4_.sellingFeePercentage = _loc3_.sellingFeePercentage;
         _loc4_.revenueLimit = _loc3_.revenueLimit;
         _loc4_.halfTaxLimit = _loc3_.halfTaxLimit;
         _inventory.setInventoryCategoryInit("marketplace");
         var _loc2_:FurniModel = _inventory.furniModel;
         if(_loc2_ != null)
         {
            _loc2_.updateView();
         }
      }
      
      private function onMarketplaceCanMakeOfferResult(param1:_SafeCls_1146) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1919 = param1.getParser();
         _loc3_.proceedOfferMaking(_loc2_.resultCode,_loc2_.tokenCount);
      }
      
      private function onMarketplaceMakeOfferResult(param1:_SafeCls_1098) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = param1.getParser();
         _loc3_.endOfferMaking(_loc2_.result);
      }
      
      private function onMarketplaceItemStats(param1:_SafeCls_585) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1347 = param1.getParser();
         _loc3_.setAveragePrice(_loc2_.furniCategoryId,_loc2_.furniTypeId,_loc2_.averagePrice);
      }
      
      private function onNotEnoughCredits(param1:_SafeCls_853) : void
      {
         if(!param1 || !_inventory)
         {
            return;
         }
         var _loc2_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.onNotEnoughCredits();
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:MarketplaceModel = null;
         if(_inventory.isInventoryCategoryInit("marketplace"))
         {
            _loc2_ = _inventory.marketplaceModel;
            if(_loc2_ == null)
            {
               return;
            }
            _loc2_.requestInitialization();
         }
      }
      
      private function onFigureSetIds(param1:_SafeCls_1288) : void
      {
         _inventory.updatePurchasedFigureSetIds(param1.getParser().figureSetIds,param1.getParser().boundFurnitureNames);
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         if(_inventory.getBoolean("effects.reactivate.on.room.entry"))
         {
            _inventory.effectsModel.reactivateLastEffect();
         }
         _inventory.furniModel.roomEntered();
      }
      
      private function addMessageFragment(param1:_SafeCls_58, param2:int, param3:int, param4:Vector.<_SafeCls_58>) : _SafeCls_58
      {
         if(param2 == 1)
         {
            return param1;
         }
         param4[param3] = param1;
         for each(var _loc5_ in param4)
         {
            if(_loc5_ == null)
            {
               return null;
            }
         }
         var _loc6_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc7_ in param4)
         {
            _loc6_.concatenate(_loc7_);
            _loc7_.dispose();
         }
         param4 = null;
         return _loc6_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_267 = "_-3n"
 * @identifier _SafeCls_292 = "_-81A"
 * @identifier _SafeCls_317 = "_-M2s"
 * @identifier _SafeCls_353 = "_-ny"
 * @identifier _SafeCls_354 = "_-52l"
 * @identifier _SafeCls_360 = "_-WR"
 * @identifier _SafeCls_375 = "_-W1t"
 * @identifier _SafeCls_378 = "_-91Z"
 * @identifier _SafeCls_390 = "_-tI"
 * @identifier _SafeCls_394 = "_-21Y"
 * @identifier _SafeCls_436 = "_-CI"
 * @identifier _SafeCls_455 = "_-kF"
 * @identifier _SafeCls_470 = "_-xK"
 * @identifier _SafeCls_483 = "_-iG"
 * @identifier _SafeCls_519 = "_-w1O"
 * @identifier _SafeCls_527 = "_-nf"
 * @identifier _SafeCls_556 = "_-bW"
 * @identifier _SafeCls_585 = "_-x1y"
 * @identifier _SafeCls_602 = "_-Re"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_677 = "_-qX"
 * @identifier _SafeCls_688 = "_-4"
 * @identifier _SafeCls_695 = "_-MH"
 * @identifier _SafeCls_702 = "_-n1O"
 * @identifier _SafeCls_756 = "_-517"
 * @identifier _SafeCls_757 = "_-V1u"
 * @identifier _SafeCls_762 = "_-Oj"
 * @identifier _SafeCls_774 = "_-F2T"
 * @identifier _SafeCls_797 = "_-L1I"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_853 = "_-62Q"
 * @identifier _SafeCls_878 = "_-31u"
 * @identifier _SafeCls_886 = "_-r1i"
 * @identifier _SafeCls_900 = "_-fV"
 * @identifier _SafeCls_997 = "_-Vp"
 * @identifier _SafeCls_1041 = "_-X1n"
 * @identifier _SafeCls_1067 = "_-Gx"
 * @identifier _SafeCls_1098 = "_-9O"
 * @identifier _SafeCls_1146 = "_-B25"
 * @identifier _SafeCls_1211 = "_-h1s"
 * @identifier _SafeCls_1226 = "_-f1"
 * @identifier _SafeCls_1248 = "_-fu"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1287 = "_-3v"
 * @identifier _SafeCls_1288 = "_-tP"
 * @identifier _SafeCls_1325 = "_-x1o"
 * @identifier _SafeCls_1328 = "_-dL"
 * @identifier _SafeCls_1329 = "_-R"
 * @identifier _SafeCls_1343 = "_-h19"
 * @identifier _SafeCls_1347 = "_-Na"
 * @identifier _SafeCls_1354 = "_-O2q"
 * @identifier _SafeCls_1358 = "_-w6"
 * @identifier _SafeCls_1387 = "_-ZF"
 * @identifier _SafeCls_1412 = "_-u1i"
 * @identifier _SafeCls_1431 = "_-wG"
 * @identifier _SafeCls_1441 = "_-tO"
 * @identifier _SafeCls_1461 = "_-KP"
 * @identifier _SafeCls_1462 = "_-C2c"
 * @identifier _SafeCls_1489 = "_-V1j"
 * @identifier _SafeCls_1503 = "_-h17"
 * @identifier _SafeCls_1507 = "_-6a"
 * @identifier _SafeCls_1537 = "_-p1T"
 * @identifier _SafeCls_1552 = "_-A1"
 * @identifier _SafeCls_1626 = "_-43"
 * @identifier _SafeCls_1637 = "_-k1e"
 * @identifier _SafeCls_1651 = "_-TM"
 * @identifier _SafeCls_1666 = "_-Pk"
 * @identifier _SafeCls_1709 = "_-L1Q"
 * @identifier _SafeCls_1715 = "_-F25"
 * @identifier _SafeCls_1720 = "_-Y1c"
 * @identifier _SafeCls_1725 = "_-42s"
 * @identifier _SafeCls_1731 = "_-5v"
 * @identifier _SafeCls_1742 = "_-91l"
 * @identifier _SafeCls_1750 = "_-mY"
 * @identifier _SafeCls_1752 = "_-b1e"
 * @identifier _SafeCls_1779 = "_-Z1t"
 * @identifier _SafeCls_1801 = "_-L2e"
 * @identifier _SafeCls_1814 = "_-Ui"
 * @identifier _SafeCls_1826 = "_-i6"
 * @identifier _SafeCls_1828 = "_-Se"
 * @identifier _SafeCls_1853 = "_-K2I"
 * @identifier _SafeCls_1861 = "_-u3"
 * @identifier _SafeCls_1864 = "_-Y1v"
 * @identifier _SafeCls_1865 = "_-92A"
 * @identifier _SafeCls_1919 = "_-y5"
 * @identifier _SafeCls_1928 = "_-l1m"
 * @identifier _SafeCls_1966 = "_-xP"
 * @identifier _SafeCls_2011 = "_-FW"
 * @identifier _SafeCls_2027 = "_-I1v"
 * @identifier _SafeCls_2029 = "_-3m"
 * @identifier _SafeCls_2031 = "_-pR"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_188 = "_-Zs"
 * @identifier _SafePkg_194 = "_-7a"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_318 = "_-pD"
 * @identifier _SafePkg_336 = "_-EM"
 * @identifier _SafePkg_355 = "_-fM"
 * @identifier _SafePkg_361 = "_-A1z"
 * @identifier _SafePkg_548 = "_-l1J"
 * @identifier _SafePkg_629 = "_-31b"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafePkg_879 = "_-4y"
 * @identifier _SafePkg_1344 = "_-W1D"
 * @identifier _SafePkg_1348 = "_-A16"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1359 = "_-31l"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafePkg_1413 = "_-so"
 * @identifier _SafePkg_1432 = "_-81"
 * @identifier _SafePkg_1508 = "_-XS"
 * @identifier _SafePkg_1726 = "_-02y"
 * @identifier _SafePkg_1732 = "_-jo"
 * @identifier _SafeStr_6737 = "_-aC"
 * @identifier _SafeStr_8344 = "_-g14"
 * @identifier _SafeStr_8348 = "_-F2F"
 * @identifier _SafeStr_8534 = "_-H2s"
 * @identifier _SafeStr_10294 = "_-Dp"
 */
