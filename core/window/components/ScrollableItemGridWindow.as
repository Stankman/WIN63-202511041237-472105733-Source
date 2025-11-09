package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class ScrollableItemGridWindow extends WindowController implements IScrollableGridWindow
   {
      
      private var _SafeStr_8271:IItemGridWindow;
      
      private var _SafeStr_7187:IScrollbarWindow;
      
      private var _SafeStr_8405:Boolean = true;
      
      public function ScrollableItemGridWindow(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _scrollBar.scrollable = _itemGrid;
         if(_scrollBar.testStateFlag(32))
         {
            hideScrollBar();
         }
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",spacing));
         _loc1_.push(createProperty("auto_arrange_items",autoArrangeItems));
         _loc1_.push(createProperty("scale_to_fit_items",scaleToFitItems));
         _loc1_.push(createProperty("resize_on_item_update",resizeOnItemUpdate));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  spacing = _loc2_.value as int;
                  break;
               case "scale_to_fit_items":
                  scaleToFitItems = _loc2_.value as Boolean;
                  break;
               case "resize_on_item_update":
                  resizeOnItemUpdate = _loc2_.value as Boolean;
                  break;
               case "auto_arrange_items":
                  autoArrangeItems = _loc2_.value as Boolean;
            }
         }
         super.properties = param1;
      }
      
      public function get autoHideScrollBar() : Boolean
      {
         return _SafeStr_8405;
      }
      
      public function set autoHideScrollBar(param1:Boolean) : void
      {
         _SafeStr_8405 = param1;
         updateScrollBarVisibility();
      }
      
      public function get iterator() : IIterator
      {
         return isConstructionReady() ? _itemGrid.iterator : null;
      }
      
      public function get scrollH() : Number
      {
         return _itemGrid.scrollH;
      }
      
      public function set scrollH(param1:Number) : void
      {
         _itemGrid.scrollH = param1;
      }
      
      public function get scrollV() : Number
      {
         return _itemGrid.scrollV;
      }
      
      public function set scrollV(param1:Number) : void
      {
         _itemGrid.scrollV = param1;
      }
      
      public function get maxScrollH() : int
      {
         return _itemGrid.maxScrollH;
      }
      
      public function get maxScrollV() : int
      {
         return _itemGrid.maxScrollV;
      }
      
      public function get visibleRegion() : Rectangle
      {
         return _itemGrid.visibleRegion;
      }
      
      public function get scrollableRegion() : Rectangle
      {
         return _itemGrid.scrollableRegion;
      }
      
      public function get scrollStepH() : Number
      {
         return _itemGrid.scrollStepH;
      }
      
      public function set scrollStepH(param1:Number) : void
      {
         _itemGrid.scrollStepH = param1;
      }
      
      public function get scrollStepV() : Number
      {
         return _itemGrid.scrollStepV;
      }
      
      public function set scrollStepV(param1:Number) : void
      {
         _itemGrid.scrollStepV = param1;
      }
      
      public function get autoArrangeItems() : Boolean
      {
         return _itemGrid.autoArrangeItems;
      }
      
      public function set autoArrangeItems(param1:Boolean) : void
      {
         _itemGrid.autoArrangeItems = param1;
      }
      
      public function get numColumns() : uint
      {
         return _itemGrid.numColumns;
      }
      
      public function get numRows() : uint
      {
         return _itemGrid.numRows;
      }
      
      public function get numGridItems() : uint
      {
         return _itemGrid.numGridItems;
      }
      
      public function get shouldRebuildGridOnResize() : Boolean
      {
         return _itemGrid.shouldRebuildGridOnResize;
      }
      
      public function set shouldRebuildGridOnResize(param1:Boolean) : void
      {
         _itemGrid.shouldRebuildGridOnResize = param1;
      }
      
      public function get spacing() : int
      {
         return _itemGrid.spacing;
      }
      
      public function set spacing(param1:int) : void
      {
         _itemGrid.spacing = param1;
      }
      
      public function set verticalSpacing(param1:int) : void
      {
         _itemGrid.verticalSpacing = param1;
      }
      
      public function get scaleToFitItems() : Boolean
      {
         return _itemGrid.scaleToFitItems;
      }
      
      public function set scaleToFitItems(param1:Boolean) : void
      {
         _itemGrid.scaleToFitItems = param1;
      }
      
      public function get resizeOnItemUpdate() : Boolean
      {
         return _itemGrid.resizeOnItemUpdate;
      }
      
      public function set resizeOnItemUpdate(param1:Boolean) : void
      {
         _itemGrid.resizeOnItemUpdate = param1;
      }
      
      public function set containerResizeToColumns(param1:Boolean) : void
      {
      }
      
      public function get containerResizeToColumns() : Boolean
      {
         return false;
      }
      
      protected function get _itemGrid() : IItemGridWindow
      {
         if(!_SafeStr_8271)
         {
            _SafeStr_8271 = findChildByTag("_ITEMGRID") as IItemGridWindow;
         }
         return _SafeStr_8271;
      }
      
      protected function get _scrollBar() : IScrollbarWindow
      {
         if(!_SafeStr_7187)
         {
            _SafeStr_7187 = findChildByTag("_SCROLLBAR") as IScrollbarWindow;
            if(_SafeStr_7187)
            {
               _SafeStr_7187.addEventListener("WE_ENABLED",scrollBarEventProc);
               _SafeStr_7187.addEventListener("WE_DISABLED",scrollBarEventProc);
            }
         }
         return _SafeStr_7187;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7187)
         {
            _SafeStr_7187.removeEventListener("WE_ENABLED",scrollBarEventProc);
            _SafeStr_7187.removeEventListener("WE_DISABLED",scrollBarEventProc);
            _SafeStr_7187 = null;
         }
         if(_SafeStr_8271)
         {
            _SafeStr_8271 = null;
         }
         super.dispose();
      }
      
      public function addGridItem(param1:_SafeCls_5959) : _SafeCls_5959
      {
         return _itemGrid.addGridItem(param1);
      }
      
      public function addGridItemAt(param1:_SafeCls_5959, param2:uint) : _SafeCls_5959
      {
         return _itemGrid.addGridItemAt(param1,param2);
      }
      
      public function getGridItemAt(param1:uint) : _SafeCls_5959
      {
         return _itemGrid.getGridItemAt(param1);
      }
      
      public function getGridItemByID(param1:uint) : _SafeCls_5959
      {
         return _itemGrid.getGridItemByID(param1);
      }
      
      public function getGridItemByName(param1:String) : _SafeCls_5959
      {
         return _itemGrid.getGridItemByName(param1);
      }
      
      public function getGridItemByTag(param1:String) : _SafeCls_5959
      {
         return _itemGrid.getGridItemByTag(param1);
      }
      
      public function getGridItemIndex(param1:_SafeCls_5959) : int
      {
         return _itemGrid.getGridItemIndex(param1);
      }
      
      public function removeGridItem(param1:_SafeCls_5959) : _SafeCls_5959
      {
         return _itemGrid.removeGridItem(param1);
      }
      
      public function removeGridItemAt(param1:int) : _SafeCls_5959
      {
         return _itemGrid.removeGridItemAt(param1);
      }
      
      public function setGridItemIndex(param1:_SafeCls_5959, param2:int) : void
      {
         _itemGrid.setGridItemIndex(param1,param2);
      }
      
      public function swapGridItems(param1:_SafeCls_5959, param2:_SafeCls_5959) : void
      {
         _itemGrid.swapGridItems(param1,param2);
      }
      
      public function swapGridItemsAt(param1:int, param2:int) : void
      {
         _itemGrid.swapGridItemsAt(param1,param2);
      }
      
      public function removeGridItems() : void
      {
         _itemGrid.removeGridItems();
      }
      
      public function destroyGridItems() : void
      {
         _itemGrid.destroyGridItems();
      }
      
      public function rebuildGridStructure() : void
      {
         _itemGrid.rebuildGridStructure();
      }
      
      protected function isConstructionReady() : Boolean
      {
         return _itemGrid && _scrollBar;
      }
      
      private function scrollBarEventProc(param1:_SafeCls_5966) : void
      {
         if(param1.type == "WE_ENABLED")
         {
            showScrollBar();
         }
         else if(param1.type == "WE_DISABLED")
         {
            hideScrollBar();
         }
      }
      
      private function hideScrollBar() : void
      {
         if(_scrollBar.visible)
         {
            _scrollBar.visible = false;
         }
      }
      
      private function showScrollBar() : void
      {
         if(!_scrollBar.visible)
         {
            _scrollBar.visible = true;
         }
      }
      
      private function updateScrollBarVisibility() : void
      {
         if(_SafeStr_8405)
         {
            if(_scrollBar.testStateFlag(32))
            {
               if(_scrollBar.visible)
               {
                  hideScrollBar();
               }
            }
         }
         else if(_scrollBar.visible)
         {
            showScrollBar();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_7187 = "_-W1C"
 * @identifier _SafeStr_8271 = "_-Bx"
 * @identifier _SafeStr_8405 = "_-6s"
 */
