package com.sulake.habbo.inventory.furni
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   
   public class FurniGridView
   {
      
      private static const PLACEMENT_ANYWHERE:int = 0;
      
      private static const PLACEMENT_IN_ROOM:int = 1;
      
      private static const PLACEMENT_NOT_IN_ROOM:int = 2;
      
      private var _SafeStr_7020:IItemGridWindow;
      
      private var _items:Vector.<GroupItem>;
      
      private var _showFloorItems:Boolean = true;
      
      private var _showWallItems:Boolean = true;
      
      private var _SafeStr_9139:int;
      
      private var _showingRentedItems:Boolean = false;
      
      private var _SafeStr_9172:Boolean = false;
      
      private var _SafeStr_8290:Boolean = true;
      
      private var _passedItems:Vector.<GroupItem>;
      
      private var _SafeStr_7249:IItemListWindow;
      
      private var _SafeStr_8415:IRegionWindow;
      
      private var _SafeStr_9496:int = 200;
      
      private var _SafeStr_3127:int = -1;
      
      private var _currentPageItems:Vector.<GroupItem>;
      
      private var _SafeStr_3352:String = "";
      
      public function FurniGridView(param1:IItemGridWindow, param2:IItemListWindow)
      {
         super();
         _SafeStr_7020 = param1;
         _SafeStr_7020.shouldRebuildGridOnResize = false;
         _items = new Vector.<GroupItem>(0);
         _passedItems = new Vector.<GroupItem>(0);
         _SafeStr_7249 = param2;
         if(_SafeStr_7249)
         {
            _SafeStr_8415 = _SafeStr_7249.removeListItemAt(0) as IRegionWindow;
         }
      }
      
      public function get visibleCount() : int
      {
         return _SafeStr_7020.numGridItems;
      }
      
      public function get currentPageItems() : Vector.<GroupItem>
      {
         return _currentPageItems;
      }
      
      private function get pageCount() : int
      {
         return _passedItems.length / _SafeStr_9496 + 1;
      }
      
      public function dispose() : void
      {
         _SafeStr_7020 = null;
         _items = null;
      }
      
      public function clearGrid() : void
      {
         if(_SafeStr_7020 != null)
         {
            _SafeStr_7020.removeGridItems();
         }
         _SafeStr_7020.destroyGridItems();
      }
      
      public function setFilter(param1:int, param2:String, param3:Boolean, param4:Boolean, param5:String, param6:int, param7:Boolean) : void
      {
         _showFloorItems = param1 == 0 || param1 == 1;
         _showWallItems = param1 == 0 || param1 == 2;
         _showingRentedItems = param3;
         _SafeStr_9172 = param4;
         _SafeStr_8290 = param7;
         _SafeStr_9139 = param6;
         _SafeStr_3352 = param5.toLowerCase();
         update();
      }
      
      public function itemWasUpdated(param1:GroupItem) : void
      {
         if(passFilter(param1))
         {
            update();
         }
      }
      
      public function getFirstThumb() : _SafeCls_5986
      {
         if(_SafeStr_7020.numGridItems == 0)
         {
            return null;
         }
         return _SafeStr_7020.getGridItemAt(0) as _SafeCls_5986;
      }
      
      public function setItems(param1:Vector.<GroupItem>) : void
      {
         _items = param1;
         update();
      }
      
      private function update() : void
      {
         var item:GroupItem;
         var changes:Boolean;
         var i:int;
         var currentItems:Vector.<GroupItem> = new Vector.<GroupItem>(0);
         for each(item in _items)
         {
            if(passFilter(item))
            {
               currentItems.push(item);
            }
         }
         if(!_SafeStr_9172 && _showingRentedItems)
         {
            currentItems = currentItems.sort(function(param1:GroupItem, param2:GroupItem):Number
            {
               var _loc5_:FurnitureItem = param1.peek();
               var _loc4_:FurnitureItem = param2.peek();
               var _loc3_:int = int(_loc4_.hasRentPeriodStarted) - int(_loc5_.hasRentPeriodStarted);
               return _loc3_ != 0 ? _loc3_ : _loc5_.secondsToExpiration - _loc4_.secondsToExpiration;
            });
         }
         if(currentItems.length == _passedItems.length)
         {
            changes = false;
            i = 0;
            while(i < currentItems.length)
            {
               if(currentItems[i] != _passedItems[i])
               {
                  changes = true;
                  break;
               }
               i = i + 1;
            }
            if(!changes)
            {
               return;
            }
         }
         _passedItems = currentItems;
         changeToPage(_SafeStr_3127,true);
         updatePaging();
      }
      
      private function changeToPage(param1:int, param2:Boolean = false) : void
      {
         if(param1 > -1)
         {
            if(_SafeStr_3127 == param1 && !param2)
            {
               return;
            }
         }
         else
         {
            param1 = 0;
         }
         _SafeStr_3127 = param1;
         if(_SafeStr_3127 >= pageCount)
         {
            _SafeStr_3127 = pageCount - 1;
         }
         _SafeStr_3127 = Math.max(_SafeStr_3127,0);
         _currentPageItems = new Vector.<GroupItem>(0);
         clearGrid();
         var _loc3_:int = _SafeStr_3127 * _SafeStr_9496;
         var _loc4_:int = _loc3_ + _SafeStr_9496;
         _loc4_ = Math.min(_loc4_,_passedItems.length);
         var _loc5_:* = _loc3_;
         while(0 < _loc4_)
         {
            _SafeStr_7020.addGridItem(_passedItems[0].window);
            _currentPageItems.push(_passedItems[0]);
            _loc5_++;
         }
      }
      
      private function updatePassedItems(param1:GroupItem) : void
      {
      }
      
      private function updatePaging() : void
      {
         if(!_SafeStr_7249)
         {
            return;
         }
         var _loc1_:int = pageCount;
         _SafeStr_7249.visible = _loc1_ > 1;
         if(_SafeStr_3127 >= _loc1_)
         {
            _SafeStr_3127 = _loc1_ - 1;
         }
         _SafeStr_3127 = Math.max(_SafeStr_3127,0);
         if(pageCount != _SafeStr_7249.numListItems)
         {
            for each(var _loc4_ in _SafeStr_7249)
            {
               _loc4_.removeEventListener("WME_CLICK",onPageEventProc);
            }
            _SafeStr_7249.destroyListItems();
            var _loc3_:int = 0;
            while(0 < _loc1_)
            {
               _loc4_ = _SafeStr_8415.clone() as IRegionWindow;
               _loc4_.addEventListener("WME_CLICK",onPageEventProc);
               null.addEventListener("WME_OVER",onPageEventProc);
               null.addEventListener("WME_OUT",onPageEventProc);
               null.id = 0;
               null.name = "page_" + 0;
               _SafeStr_7249.addListItem(null);
               _loc3_++;
            }
         }
         _loc3_ = 0;
         while(0 < _loc1_)
         {
            _loc4_ = _SafeStr_7249.getListItemAt(0) as IRegionWindow;
            var _loc2_:ITextWindow = _loc4_.findChildByTag("PAGE") as ITextWindow;
            null.caption = (0).toString();
            if(0 == _SafeStr_3127)
            {
               null.underline = true;
               null.textColor = 16711680;
            }
            else
            {
               null.underline = false;
               null.textColor = 0;
            }
            _loc3_++;
         }
      }
      
      private function onPageEventProc(param1:WindowMouseEvent) : void
      {
         var _loc3_:int = param1.window.id;
         var _loc2_:ITextWindow = (param1.target as _SafeCls_5986).findChildByTag("PAGE") as ITextWindow;
         switch(param1.type)
         {
            case "WME_CLICK":
               changeToPage(_loc3_);
               updatePaging();
               break;
            case "WME_OVER":
               _loc2_.textColor = 16711680;
               break;
            case "WME_OUT":
               if(_loc3_ != _SafeStr_3127)
               {
                  _loc2_.textColor = 0;
               }
         }
      }
      
      private function passFilter(param1:GroupItem) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(!_showFloorItems && !param1.isWallItem)
         {
            return false;
         }
         if(!_showWallItems && param1.isWallItem)
         {
            return false;
         }
         if(!_SafeStr_9172 && _showingRentedItems != param1.isRented)
         {
            return false;
         }
         if(!_SafeStr_8290 && param1.isNft())
         {
            return false;
         }
         if(_SafeStr_9139 == 1 && param1.flatId == -1)
         {
            return false;
         }
         if(_SafeStr_9139 == 2 && param1.flatId > -1)
         {
            return false;
         }
         if(_SafeStr_3352.length > 0)
         {
            _loc2_ = param1.name.toLowerCase();
            _loc3_ = param1.description.toLowerCase();
            if(_loc2_.indexOf(_SafeStr_3352) == -1 && _loc3_.indexOf(_SafeStr_3352) == -1)
            {
               return false;
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_3127 = "_-gv"
 * @identifier _SafeStr_3352 = "_-81C"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7249 = "_-61L"
 * @identifier _SafeStr_8290 = "_-81O"
 * @identifier _SafeStr_8415 = "_-OI"
 * @identifier _SafeStr_9139 = "_-T1j"
 * @identifier _SafeStr_9172 = "_-pQ"
 * @identifier _SafeStr_9496 = "_-w1k"
 */
