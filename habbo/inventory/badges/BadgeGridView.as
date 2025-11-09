package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class BadgeGridView
   {
      
      private var _SafeStr_6543:BadgesView;
      
      private var _SafeStr_7020:IItemGridWindow;
      
      private var _items:Vector.<Badge>;
      
      private var _passedItems:Vector.<Badge>;
      
      private var _SafeStr_7249:IItemListWindow;
      
      private var _SafeStr_8415:IRegionWindow;
      
      private var _SafeStr_9496:int = 200;
      
      private var _SafeStr_3127:int = -1;
      
      private var _currentPageItems:Vector.<Badge>;
      
      private var _SafeStr_3352:String = "";
      
      public function BadgeGridView(param1:BadgesView, param2:IItemGridWindow, param3:IItemListWindow)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7020 = param2;
         _SafeStr_7020.shouldRebuildGridOnResize = false;
         _items = new Vector.<Badge>(0);
         _passedItems = new Vector.<Badge>(0);
         _SafeStr_7249 = param3;
         if(_SafeStr_7249)
         {
            _SafeStr_8415 = _SafeStr_7249.removeListItemAt(0) as IRegionWindow;
         }
      }
      
      public function get visibleCount() : int
      {
         return _SafeStr_7020.numGridItems;
      }
      
      public function get currentPageItems() : Vector.<Badge>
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
      
      public function setFilter(param1:int, param2:String, param3:String) : void
      {
         _SafeStr_3352 = param3 == null ? "" : param3.toLowerCase();
         update();
      }
      
      public function itemWasUpdated(param1:Badge) : void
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
      
      public function setItems(param1:Vector.<Badge>) : void
      {
         _items = param1;
         update();
      }
      
      private function update() : void
      {
         var _loc2_:* = null;
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc1_:Vector.<Badge> = new Vector.<Badge>(0);
         for each(_loc2_ in _items)
         {
            if(passFilter(_loc2_))
            {
               _loc1_.push(_loc2_);
            }
         }
         if(_loc1_.length == _passedItems.length)
         {
            _loc3_ = false;
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               if(_loc1_[_loc4_] != _passedItems[_loc4_])
               {
                  _loc3_ = true;
                  break;
               }
               _loc4_++;
            }
            if(!_loc3_)
            {
               return;
            }
         }
         _passedItems = _loc1_;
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
         _currentPageItems = new Vector.<Badge>(0);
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
      
      private function updatePassedItems(param1:Badge) : void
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
      
      private function passFilter(param1:Badge) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(param1 == null || param1.badgeName == null || param1.badgeDescription == null)
         {
            return false;
         }
         if(_SafeStr_3352.length > 0)
         {
            _loc2_ = param1.badgeName.toLowerCase();
            _loc3_ = param1.badgeDescription.toLowerCase();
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
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7249 = "_-61L"
 * @identifier _SafeStr_8415 = "_-OI"
 * @identifier _SafeStr_9496 = "_-w1k"
 */
