package com.sulake.habbo.inventory.badges
{
   import _SafePkg_512._SafeCls_1314;
   import _SafePkg_512._SafeCls_811;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   
   public class BadgesModel implements IInventoryModel
   {
      
      public static const BADGES_ALL:int = -1;
      
      public static const BADGES_INACTIVE:int = 0;
      
      public static const BADGES_ACTIVE:int = 1;
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _SafeStr_6543:BadgesView;
      
      private var _SafeStr_2223:Vector.<Badge>;
      
      private var _SafeStr_7017:Vector.<Badge>;
      
      private var _SafeStr_6964:_SafeCls_58;
      
      private var _assets:_SafeCls_55;
      
      private var _communication:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _disposed:Boolean = false;
      
      private const MAX_ACTIVE_BADGE_COUNT:int = 5;
      
      public function BadgesModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _SafeStr_2223 = new Vector.<Badge>(0);
         _SafeStr_7017 = new Vector.<Badge>(0);
         _assets = param4;
         _communication = param3;
         _SafeStr_6543 = new BadgesView(this,param2,param4);
         _SafeStr_6964 = new _SafeCls_58();
         initBadgeWindowAsset();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function initBadgeWindowAsset() : void
      {
         var _loc2_:IAsset = _assets.getAssetByName("inventory_thumb_xml");
         var _loc1_:XmlAsset = XmlAsset(_loc2_);
         if(Badge._SafeStr_8503 == null)
         {
            Badge._SafeStr_8503 = _windowManager.buildFromXML(XML(_loc1_.content)) as _SafeCls_5986;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(Badge._SafeStr_8503 != null)
         {
            Badge._SafeStr_8503.dispose();
            Badge._SafeStr_8503 = null;
         }
         _disposed = true;
         _SafeStr_2452 = null;
         _windowManager = null;
         _SafeStr_2223 = null;
         _SafeStr_7017 = null;
         if(_SafeStr_6964)
         {
            _SafeStr_6964.dispose();
            _SafeStr_6964 = null;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _assets = null;
         _communication = null;
      }
      
      public function requestInitialization() : void
      {
         _communication.connection.send(new _SafeCls_811());
      }
      
      public function getMaxActiveCount() : int
      {
         return 5;
      }
      
      public function updateView() : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.updateAll(null);
         }
      }
      
      public function updateActionView() : void
      {
         _SafeStr_6543.updateActionView();
      }
      
      private function startWearingBadge(param1:Badge) : void
      {
         _SafeStr_7017.push(param1);
         param1.isInUse = true;
      }
      
      private function stopWearingBadge(param1:Badge) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7017.length)
         {
            if(_SafeStr_7017[_loc2_] == param1)
            {
               _SafeStr_7017.splice(_loc2_,1);
               param1.isInUse = false;
               return;
            }
            _loc2_++;
         }
      }
      
      private function resetBadges() : void
      {
         if(_SafeStr_6964)
         {
            _SafeStr_6964.dispose();
            _SafeStr_6964 = null;
         }
         if(_SafeStr_2223 != null)
         {
            for each(var _loc1_ in _SafeStr_2223)
            {
               _loc1_.dispose();
            }
            _SafeStr_2223 = null;
         }
         if(_SafeStr_7017 != null)
         {
            _SafeStr_7017 = null;
         }
      }
      
      public function initBadges(param1:_SafeCls_58) : void
      {
         resetBadges();
         _SafeStr_2223 = new Vector.<Badge>(0);
         _SafeStr_7017 = new Vector.<Badge>(0);
         _SafeStr_6964 = new _SafeCls_58();
         for each(var _loc4_ in param1.getKeys())
         {
            var _loc3_:int = param1.getValue(_loc4_);
            var _loc6_:Boolean = _SafeStr_2452.unseenItemTracker.isUnseen(4,0);
            var _loc5_:String = controller.localization.getBadgeName(_loc4_);
            var _loc7_:String = controller.localization.getBadgeDesc(_loc4_);
            var _loc2_:Badge = new Badge(this,_loc4_,null,null,false);
            _SafeStr_2223.push(null);
         }
      }
      
      public function updateBadge(param1:String, param2:Boolean, param3:int = 0) : void
      {
         var _loc7_:Boolean = false;
         var _loc6_:String = null;
         var _loc8_:String = null;
         var _loc4_:Badge = null;
         if(param3 > 0 && !_SafeStr_6964.hasKey(param1))
         {
            _SafeStr_6964.add(param1,param3);
         }
         var _loc5_:Badge = getBadge(param1);
         if(_loc5_ != null)
         {
            if(_loc5_.isInUse != param2)
            {
               if(param2)
               {
                  startWearingBadge(_loc5_);
               }
               else
               {
                  stopWearingBadge(_loc5_);
               }
            }
         }
         else
         {
            _loc7_ = _SafeStr_2452.unseenItemTracker.isUnseen(4,param3);
            _loc6_ = controller.localization.getBadgeName(param1);
            _loc8_ = controller.localization.getBadgeDesc(param1);
            _loc4_ = new Badge(this,param1,_loc6_,_loc8_,_loc7_);
            if(_loc7_)
            {
               _SafeStr_2223.unshift(_loc4_);
            }
            else
            {
               _SafeStr_2223.push(_loc4_);
            }
            if(param2)
            {
               startWearingBadge(_loc4_);
            }
         }
      }
      
      private function getBadge(param1:String) : Badge
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2223.length)
         {
            _loc2_ = _SafeStr_2223[_loc3_];
            if(_loc2_.badgeId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function removeBadge(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2223.length)
         {
            _loc2_ = _SafeStr_2223[_loc3_];
            if(_loc2_.badgeId == param1)
            {
               _SafeStr_2223.splice(_loc3_,1);
               stopWearingBadge(_loc2_);
               updateView();
               return;
            }
            _loc3_++;
         }
      }
      
      public function toggleBadgeWearing(param1:String) : void
      {
         var _loc2_:Badge = getBadge(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.isInUse)
            {
               stopWearingBadge(_loc2_);
            }
            else
            {
               startWearingBadge(_loc2_);
            }
            saveBadgeSelection();
         }
      }
      
      public function saveBadgeSelection() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Badge = null;
         var _loc1_:_SafeCls_1314 = new _SafeCls_1314();
         var _loc3_:Vector.<Badge> = getBadges(1);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            _loc1_.addActivatedBadge(_loc2_.badgeId);
            _loc4_++;
         }
         _communication.connection.send(_loc1_);
      }
      
      public function setBadgeSelected(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2223.length)
         {
            _loc2_ = _SafeStr_2223[_loc3_] as Badge;
            if(_loc2_ != null)
            {
               _loc2_.isSelected = _loc2_.badgeId == param1;
            }
            _loc3_++;
         }
         updateActionView();
      }
      
      public function forceSelection() : void
      {
         var _loc1_:Badge = getSelectedBadge();
         if(_loc1_ != null)
         {
            return;
         }
         var _loc3_:Vector.<Badge> = getBadges(0);
         if(_loc3_ != null && _loc3_.length > 0)
         {
            _loc1_ = _loc3_[0] as Badge;
            _loc1_.isSelected = true;
            updateView();
            return;
         }
         var _loc2_:Vector.<Badge> = getBadges(1);
         if(_loc2_ != null && _loc2_.length > 0)
         {
            _loc1_ = _loc2_[0] as Badge;
            _loc1_.isSelected = true;
            updateView();
         }
      }
      
      public function getSelectedBadge(param1:int = -1) : Badge
      {
         var _loc4_:int = 0;
         var _loc3_:Badge = null;
         var _loc2_:Vector.<Badge> = getBadges(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.isSelected)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getBadges(param1:int = -1) : Vector.<Badge>
      {
         var _loc3_:* = undefined;
         switch(param1 - -1)
         {
            case 0:
               return _SafeStr_2223;
            case 1:
               _loc3_ = new Vector.<Badge>(0);
               for each(var _loc2_ in _SafeStr_2223)
               {
                  if(!_loc2_.isInUse)
                  {
                     _loc3_.push(_loc2_);
                  }
               }
               return _loc3_;
            case 2:
               return _SafeStr_7017;
            default:
               _SafeCls_48.log("Unexpected filter. Returning an empty array to maintain backward compatibility");
               return new Vector.<Badge>(0);
         }
      }
      
      public function getBadgeFromActive(param1:int) : Badge
      {
         return getItemInIndex(param1,1);
      }
      
      public function getBadgeFromInactive(param1:int) : Badge
      {
         return getItemInIndex(param1,0);
      }
      
      public function getItemInIndex(param1:int, param2:int = -1) : Badge
      {
         var _loc3_:Vector.<Badge> = getBadges(param2);
         if(param1 < 0 || param1 >= _loc3_.length)
         {
            return null;
         }
         return _loc3_[param1];
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _SafeStr_6543.getWindowContainer();
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_6543.isVisible)
         {
            resetUnseenItems();
         }
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "badges" && _SafeStr_2452.isVisible)
         {
            _SafeStr_2452.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_BADGES"));
         }
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_2452;
      }
      
      public function resetUnseenItems() : void
      {
         if(!_SafeStr_2452.isMainViewActive)
         {
            return;
         }
         _SafeStr_2452.unseenItemTracker.resetCategory(4);
         for each(var _loc1_ in _SafeStr_2223)
         {
            _loc1_.isUnseen = false;
         }
         updateView();
         _SafeStr_2452.updateUnseenItemCounts();
      }
      
      public function selectItemById(param1:String) : void
      {
         setBadgeSelected(param1);
      }
      
      public function removeSelections() : void
      {
         for each(var _loc1_ in _SafeStr_2223)
         {
            _loc1_.isSelected = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_811 = "_-j1K"
 * @identifier _SafeCls_1314 = "_-Bd"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_512 = "_-A2Z"
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6964 = "_-S1z"
 * @identifier _SafeStr_7017 = "_-QJ"
 * @identifier _SafeStr_8503 = "_-Ep"
 */
