package com.sulake.habbo.navigator.view
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import flash.utils.getTimer;
   
   public class LiftView implements _SafeCls_75
   {
      
      private static const AUTO_CYCLE_TIMEOUT_MS:uint = 8000;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_8678:_SafeCls_6057;
      
      private var _SafeStr_8359:IItemListWindow;
      
      private var _SafeStr_9765:IRegionWindow;
      
      private var _SafeStr_6769:int = -1;
      
      private var _SafeStr_8184:uint = getTimer();
      
      public function LiftView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         _navigator.registerUpdateReceiver(this,1000);
      }
      
      public function dispose() : void
      {
         _navigator.removeUpdateReceiver(this);
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function set pagerIconTemplate(param1:IRegionWindow) : void
      {
         _SafeStr_9765 = param1;
      }
      
      public function set borderWindow(param1:_SafeCls_6057) : void
      {
         _SafeStr_8678 = param1;
         _SafeStr_8359 = IItemListWindow(_SafeStr_8678.findChildByName("pager_itemlist"));
         IRegionWindow(_SafeStr_8678.findChildByName("room_image_click_region")).procedure = goToRoomRegionProcedure;
      }
      
      public function refresh(param1:Boolean = true) : void
      {
         _SafeStr_8359.destroyListItems();
         _SafeStr_6769 = param1 ? 0 : _SafeStr_6769;
         var _loc2_:int = 0;
         while(0 < _navigator.liftDataContainer.liftedRooms.length)
         {
            _SafeStr_8359.addListItem(_SafeStr_9765.clone());
            _loc2_++;
         }
         setPagerToSelectedPage();
         drawSelectedPage();
      }
      
      private function setPagerToSelectedPage() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IRegionWindow = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_8359.numListItems)
         {
            _loc2_ = IRegionWindow(_SafeStr_8359.getListItemAt(_loc1_));
            IStaticBitmapWrapperWindow(_loc2_.findChildByName("icon")).assetUri = _loc1_ == _SafeStr_6769 ? "progress_disk_flat_on" : "progress_disk_flat_off";
            _loc2_.id = _loc1_;
            _loc2_.procedure = pagerPageProcedure;
            _loc1_++;
         }
      }
      
      private function drawSelectedPage() : void
      {
         setPagerToSelectedPage();
         IStaticBitmapWrapperWindow(_SafeStr_8678.findChildByName("room_image")).assetUri = _navigator.liftDataContainer.getUrlForLiftImageAtIndex(_SafeStr_6769);
         if(_SafeStr_6769 < _navigator.liftDataContainer.liftedRooms.length)
         {
            _SafeStr_8678.findChildByName("caption_text").caption = _navigator.liftDataContainer.liftedRooms[_SafeStr_6769].caption;
         }
      }
      
      private function autoCycleToNextPage() : void
      {
         _SafeStr_6769 = _SafeStr_6769 + 1;
         if(_SafeStr_6769 > _navigator.liftDataContainer.liftedRooms.length - 1)
         {
            _SafeStr_6769 = 0;
         }
         refresh(false);
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = uint(getTimer());
         if(_SafeStr_8184 + 8000 < _loc2_)
         {
            autoCycleToNextPage();
            _SafeStr_8184 = _loc2_;
         }
      }
      
      private function pagerPageProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(param2.id != _SafeStr_6769)
            {
               _SafeStr_6769 = param2.id;
               drawSelectedPage();
               _SafeStr_8184 = getTimer();
               _navigator.trackEventLog("browse.promotion","Promotion","",_SafeStr_6769);
            }
         }
      }
      
      private function goToRoomRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_navigator.liftDataContainer.liftedRooms.length > _SafeStr_6769)
            {
               _navigator.goToRoom(_navigator.liftDataContainer.liftedRooms[_SafeStr_6769].flatId,"promotion");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_6769 = "_-A2E"
 * @identifier _SafeStr_8184 = "_-Aj"
 * @identifier _SafeStr_8359 = "_-YX"
 * @identifier _SafeStr_8678 = "_-Kh"
 * @identifier _SafeStr_9765 = "_-F1m"
 */
