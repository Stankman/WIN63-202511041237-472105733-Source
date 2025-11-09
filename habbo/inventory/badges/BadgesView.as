package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class BadgesView implements IInventoryView
   {
      
      private static const GRID_UPDATE_DELAY_MS:int = 100;
      
      private static const GRID_ITEMS_PER_UPDATE:int = 25;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:BadgesModel;
      
      private var _SafeStr_8367:IItemGridWindow;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_7020:BadgeGridView;
      
      public function BadgesView(param1:BadgesModel, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_6558 = param1;
         _windowManager = param2;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6543 && _SafeStr_6543.parent != null && _SafeStr_6543.visible;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _windowManager = null;
         _SafeStr_6558 = null;
         if(_SafeStr_7020 != null)
         {
            _SafeStr_7020.dispose();
            _SafeStr_7020 = null;
         }
         _SafeStr_8367 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return null;
         }
         return _SafeStr_6543;
      }
      
      public function updateAll(param1:String) : void
      {
         updateListViews(param1);
         updateActionView();
      }
      
      public function updateActionView() : void
      {
         var _loc2_:* = undefined;
         if(!_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_5973 = _SafeStr_6543.findChildByName("wearBadge_button") as _SafeCls_5973;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:Badge = _SafeStr_6558.getSelectedBadge();
         if(_loc1_ == null)
         {
            _loc3_.disable();
            setBadgeName(null);
            _SafeStr_6543.findChildByName("badge_image").visible = false;
         }
         else
         {
            if(_loc1_.isInUse)
            {
               _loc3_.caption = "${inventory.badges.clearbadge}";
            }
            else
            {
               _loc3_.caption = "${inventory.badges.wearbadge}";
            }
            setBadgeName(_loc1_.badgeName);
            _SafeCls_6241(_SafeCls_6062(_SafeStr_6543.findChildByName("badge_image")).widget).badgeId = _loc1_.badgeId;
            _SafeStr_6543.findChildByName("badge_image").visible = true;
            _loc2_ = _SafeStr_6558.getBadges(1);
            if(_loc2_ != null && _loc2_.length >= _SafeStr_6558.getMaxActiveCount() && !_loc1_.isInUse)
            {
               _loc3_.disable();
            }
            else
            {
               _loc3_.enable();
            }
         }
      }
      
      private function init() : void
      {
         _SafeStr_6543 = _SafeStr_6558.controller.view.getView("badges");
         _SafeStr_6543.procedure = windowEventProc;
         _SafeStr_6543.visible = false;
         var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("wearBadge_button");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onWearBadgeClick);
         }
         var _loc1_:IItemGridWindow = _SafeStr_6543.findChildByName("inactive_items") as IItemGridWindow;
         var _loc2_:IItemListWindow = _SafeStr_6543.findChildByName("item_grid_pages") as IItemListWindow;
         _loc2_.enableScrollByDragging = true;
         _SafeStr_7020 = new BadgeGridView(this,_loc1_,_loc2_);
         _SafeStr_8367 = _SafeStr_6543.findChildByName("active_items") as IItemGridWindow;
         _SafeStr_6543.findChildByName("filter").caption = "";
         _SafeStr_6543.findChildByName("clear_filter_button").visible = false;
         _SafeStr_4000 = true;
      }
      
      private function updateListViews(param1:String) : void
      {
         var _loc2_:Badge = null;
         var _loc3_:int = 0;
         if(!_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         _SafeStr_8367.removeGridItems();
         _SafeStr_7020.setFilter(0,param1,param1);
         _SafeStr_7020.setItems(_SafeStr_6558.getBadges(0));
         var _loc4_:Vector.<Badge> = _SafeStr_6558.getBadges(1);
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_] as Badge;
            _SafeStr_8367.addGridItem(_loc2_.window);
            _loc3_++;
         }
      }
      
      private function setBadgeName(param1:String) : void
      {
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_6543.findChildByName("badgeName") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            _loc2_.text = "";
         }
         else
         {
            _loc2_.text = "";
            _loc2_.text = param1;
         }
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:WindowKeyboardEvent = null;
         if(param1.type == "WME_CLICK")
         {
            var _loc4_:* = param2.name;
            if("clear_filter_button" === _loc4_)
            {
               _SafeStr_6543.findChildByName("filter").caption = "";
               param2.visible = false;
               updateAll(null);
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc3_ = param1 as WindowKeyboardEvent;
            _loc4_ = param2.name;
            if("filter" === _loc4_)
            {
               _SafeStr_6543.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc3_.keyCode == 13)
               {
                  updateAll(param2.caption);
               }
            }
         }
      }
      
      private function onWearBadgeClick(param1:_SafeCls_5966) : void
      {
         var _loc2_:Badge = _SafeStr_6558.getSelectedBadge();
         if(_loc2_ != null)
         {
            _SafeStr_6558.toggleBadgeWearing(_loc2_.badgeId);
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
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_8367 = "_-22E"
 */
