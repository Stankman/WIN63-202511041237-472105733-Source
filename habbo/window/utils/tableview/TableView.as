package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6083;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class TableView implements _SafeCls_47
   {
      
      private static var SKIP_SCROLL_RESIZE:int = 500;
      
      private static var LAZY_CHUNKING:int = 30;
      
      private static var LAZY_CHUNKING_MINIMAL:int = 8;
      
      private static var SCROLL_BUFFER:int = 24;
      
      private static var SCROLL_BUFFER_MINIMAL:int = 2;
      
      private static var TABLE_MARGIN:int = 5;
      
      private static var SCROLLBAR_OFFSET:int = 21;
      
      private var _SafeStr_8720:Vector.<TableRowView>;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_2186:Boolean;
      
      private var _parent:_SafeCls_5986;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7121:IItemListWindow;
      
      private var _SafeStr_7699:_SafeCls_6083;
      
      private var _SafeStr_8375:ITextWindow;
      
      private var _SafeStr_7387:IItemListWindow;
      
      private var _SafeStr_9575:CellTemplate;
      
      private var _SafeStr_6941:Vector.<TableColumn>;
      
      private var _rowModels:Vector.<TableRowModel>;
      
      private var _SafeStr_7809:Dictionary;
      
      private var _canSelect:Boolean;
      
      private var _onRowClickedCallback:Function = null;
      
      private var _onRowSelectedCallback:Function = null;
      
      private var _onRowHoverCallback:Function = null;
      
      private var _onCellEditCallback:Function = null;
      
      private var _SafeStr_9163:Boolean = true;
      
      private var _SafeStr_8854:Boolean = false;
      
      private var _SafeStr_6808:TableRowModel = null;
      
      private var _SafeStr_6866:TableRowModel = null;
      
      private var _ignoreListeners:Boolean = false;
      
      private var _SafeStr_8600:DeBouncer;
      
      private var _forceUpdate:Boolean = false;
      
      private var _SafeStr_9126:Boolean = false;
      
      private var _needScrollReset:Boolean = false;
      
      public function TableView(param1:_SafeCls_4295, param2:_SafeCls_5986, param3:Boolean = false, param4:Boolean = false)
      {
         super();
         _parent = param2;
         _SafeStr_8600 = new DeBouncer(150,300,manageRowViews);
         _SafeStr_9126 = param4;
         _container = param1.buildFromXML(param1.assets.getAssetByName("table_view_xml").content as XML) as _SafeCls_5986;
         param2.addChild(_container);
         _SafeStr_7121 = _container.findChildByName("table_titlerow") as IItemListWindow;
         _SafeStr_7699 = _container.findChildByName("splitter") as _SafeCls_6083;
         tableContents.removeListItem(_SafeStr_7121);
         tableContents.removeListItem(_SafeStr_7699);
         _SafeStr_8375 = _SafeStr_7121.removeListItemAt(0) as ITextWindow;
         _SafeStr_7387 = tableItems.removeListItemAt(1) as IItemListWindow;
         _SafeStr_9575 = new CellTemplate(_SafeStr_7387.removeListItemAt(0) as IRegionWindow);
         _container.width = param2.width;
         _container.height = param2.height;
         updateTableItemsHeight();
         resizeHorizontally();
         updateEmptyText();
         if(param3)
         {
            _container.setParamFlag(2048,true);
         }
         tableContents.addEventListener("WE_RESIZED",onTableContentsResized);
         tableItems.findChildByTag("_ITEMLIST").addEventListener("WE_SCROLL",onScrolled);
      }
      
      public function initialize(param1:Vector.<TableColumn>, param2:Boolean = true, param3:Boolean = true) : void
      {
         if(_SafeStr_2186)
         {
            return;
         }
         _canSelect = param3;
         _SafeStr_8720 = new Vector.<TableRowView>();
         _rowModels = new Vector.<TableRowModel>();
         _SafeStr_7809 = new Dictionary();
         _SafeStr_9163 = param2;
         if(param2)
         {
            tableContents.addListItemAt(_SafeStr_7121,0);
            tableContents.addListItemAt(_SafeStr_7699,1);
         }
         else
         {
            updateTableItemsHeight();
            updateEmptyText();
         }
         initializeColumns(param1);
         _SafeStr_2186 = true;
      }
      
      private function updateTableItemsHeight() : void
      {
         tableItems.height = tableContents.height - (_SafeStr_9163 ? _SafeStr_7121.height + _SafeStr_7699.height : 0);
         onScrollBarVisibilityMayHaveChanged();
      }
      
      private function updateEmptyText() : void
      {
         if(_SafeStr_9163)
         {
            emptyTextContainer.y = _SafeStr_7121.height + _SafeStr_7699.height;
            emptyTextContainer.height = tableContents.height - emptyTextContainer.y;
         }
         else
         {
            emptyTextContainer.y = 0;
            emptyTextContainer.height = tableContents.height;
         }
         emptyTextContainer.visible = _rowModels == null || _rowModels.length == 0;
      }
      
      private function onTableContentsResized(param1:_SafeCls_5966) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         updateTableItemsHeight();
         manageRowViewsWithDebounce();
      }
      
      private function onScrolled(param1:_SafeCls_5966) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         manageRowViewsWithDebounce();
      }
      
      private function initializeColumns(param1:Vector.<TableColumn>) : void
      {
         _SafeStr_6941 = param1;
         for each(var _loc4_ in param1)
         {
            var _loc3_:ITextWindow = _SafeStr_8375.clone() as ITextWindow;
            null.text = _loc4_.columnName;
            var _loc2_:int = getCellWidth(_loc4_.id);
            null.width = 0;
            null.autoSize = _loc4_.alignment;
            _SafeStr_7121.addListItem(null);
         }
      }
      
      public function setObjects(param1:Vector.<ITableObject>, param2:Boolean = false) : void
      {
         if(!_SafeStr_2186)
         {
            return;
         }
         if(param1.length == 0)
         {
            clear();
            return;
         }
         _ignoreListeners = true;
         var _loc7_:int = int(_rowModels.length);
         var _loc8_:Boolean = false;
         var _loc11_:Dictionary = new Dictionary();
         var _loc3_:Vector.<TableRowModel> = new Vector.<TableRowModel>();
         for each(var _loc13_ in param1)
         {
            var _loc9_:TableRowModel = getRowForObject(null);
            if(_loc9_ != null)
            {
               null.update(null);
               _loc11_[null] = true;
               _loc3_.push(null);
            }
            else
            {
               _loc3_.push(null);
            }
         }
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         for each(var _loc10_ in _rowModels)
         {
            if(!(_loc10_ in _loc11_))
            {
               if(_SafeStr_6808 == _loc10_)
               {
                  _SafeStr_6808 = null;
                  _loc4_ = true;
               }
               if(_SafeStr_6866 == _loc10_)
               {
                  _SafeStr_6866 = null;
                  _loc5_ = true;
               }
               if(_loc10_.view != null)
               {
                  recycleRowView(_loc10_.view);
                  _loc10_.view = null;
                  _forceUpdate = true;
               }
               _loc8_ = true;
               _loc10_.dispose();
            }
         }
         _SafeStr_7809 = new Dictionary();
         var _loc6_:int = 0;
         while(0 < param1.length)
         {
            _loc13_ = param1[0];
            var _loc12_:TableRowModel = _loc3_[0];
            if(_loc12_ == null)
            {
               _loc12_ = new TableRowModel(null,0);
               _loc3_[0] = null;
               _loc8_ = true;
            }
            _SafeStr_7809[null.identifier] = null;
            if(null.i != 0)
            {
               _loc8_ = true;
            }
            _loc6_ = 0 + 1;
         }
         _rowModels = _loc3_;
         _ignoreListeners = false;
         _needScrollReset ||= param2;
         if(_loc8_)
         {
            _loc6_ = 0;
            while(0 < _rowModels.length)
            {
               _rowModels[0].index = 0;
               _loc6_ = 0 + 1;
            }
         }
         if(_loc8_ || _needScrollReset)
         {
            manageRowViewsWithDebounce();
         }
         if(_loc7_ != _rowModels.length)
         {
            itemListAmountChanged();
         }
         if(_loc4_ && _onRowSelectedCallback != null)
         {
            _onRowSelectedCallback(null);
         }
         if(_loc5_ && _onRowHoverCallback != null)
         {
            _onRowHoverCallback(null);
         }
      }
      
      public function manageRowViewsWithDebounce() : void
      {
         if(manageRowViews(true))
         {
            _SafeStr_8600.trigger();
         }
      }
      
      private function manageRowViews(param1:Boolean = false) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc11_:Number = NaN;
         if(!param1 && _needScrollReset)
         {
            tableItems.scrollV = 0;
            _needScrollReset = false;
            _forceUpdate = true;
         }
         var _loc9_:_SafeCls_5959 = tableItems.getListItemAt(0);
         var _loc5_:_SafeCls_5959 = tableItems.getListItemAt(tableItems.numListItems - 1);
         var _loc7_:int = visibleRangeFirstIndex;
         var _loc13_:int = visibleRangeLastIndex;
         var _loc15_:int = int(_SafeStr_7387.height);
         var _loc8_:Vector.<_SafeCls_5959> = new Vector.<_SafeCls_5959>();
         _loc8_.push(_loc9_);
         var _loc2_:int = _loc7_ * _loc15_;
         var _loc6_:int = Math.max(0,_rowModels.length - 1 - _loc13_) * _loc15_;
         var _loc3_:Boolean = _forceUpdate || _rowModels.length < SKIP_SCROLL_RESIZE && (_loc2_ != _loc9_.height || _loc6_ != _loc5_.height);
         if(_loc3_ && param1)
         {
            return true;
         }
         for each(var _loc14_ in _rowModels)
         {
            if(shouldBeVisible(_loc14_,_loc7_,_loc13_))
            {
               if(_loc14_.view == null)
               {
                  if(!param1)
                  {
                     _loc14_.view = createOrReuseTableRowView(_loc14_);
                  }
                  _loc3_ = true;
               }
               if(!param1)
               {
                  _loc8_.push(_loc14_.view.container);
               }
            }
            else if(_loc14_.view != null)
            {
               if(!param1)
               {
                  recycleRowView(_loc14_.view);
                  _loc14_.view = null;
               }
               _loc3_ = true;
            }
         }
         if(param1)
         {
            return _loc3_ || _needScrollReset;
         }
         _loc8_.push(_loc5_);
         _forceUpdate = false;
         _ignoreListeners = true;
         if(_loc3_)
         {
            tableItems.autoArrangeItems = false;
            _loc10_ = Number(tableItems.scrollableRegion.height);
            _loc4_ = Number(tableItems.visibleRegion.y);
            _loc11_ = Number(tableItems.scrollV);
            tableItems.removeListItems();
            _loc9_.height = _loc2_;
            _loc5_.height = _loc6_;
            var _loc12_:int = 0;
            for each(var _loc16_ in _loc8_)
            {
               _loc16_.y = 0;
               tableItems.addListItem(_loc16_);
               _loc12_ = 0 + _loc16_.height;
            }
            if(0 != _loc10_)
            {
               if(0 > tableItems.height)
               {
                  tableItems.scrollV = _loc4_ / (0 - tableItems.height);
               }
               else
               {
                  _loc5_.height += tableItems.height - 0;
                  _loc5_.width = rowWidth;
                  tableItems.scrollV = 0;
               }
            }
            else
            {
               tableItems.scrollV = _loc11_;
            }
            tableItems.autoArrangeItems = true;
            onScrollBarVisibilityMayHaveChanged();
         }
         _ignoreListeners = false;
         return _loc3_;
      }
      
      public function scrollToTop() : void
      {
         tableItems.scrollV = 0;
      }
      
      private function shouldBeVisible(param1:TableRowModel, param2:int, param3:int) : Boolean
      {
         return param1.i >= param2 && param1.i <= param3;
      }
      
      private function get visibleRangeFirstIndex() : int
      {
         var _loc5_:int = int(_SafeStr_7387.height);
         var _loc3_:Rectangle = tableItems.visibleRegion;
         var _loc2_:int = _loc3_.y;
         var _loc4_:int = _loc2_ / _loc5_;
         var _loc1_:int = Math.min(_loc4_ - 1,_rowModels.length - tableItems.height / _loc5_);
         _loc1_ -= scrollBuffer + _loc1_ % lazyChunking;
         return Math.max(0,_loc1_);
      }
      
      private function get visibleRangeLastIndex() : int
      {
         var _loc5_:int = int(_SafeStr_7387.height);
         var _loc4_:Rectangle = tableItems.visibleRegion;
         var _loc3_:int = _loc4_.y + _loc4_.height;
         var _loc2_:int = _loc3_ / _loc5_;
         var _loc1_:int = Math.min(_loc2_ + 1,_rowModels.length - 1);
         return int(_loc1_ + (scrollBuffer + lazyChunking - _loc1_ % lazyChunking));
      }
      
      private function get lazyChunking() : int
      {
         return _SafeStr_9126 ? LAZY_CHUNKING_MINIMAL : LAZY_CHUNKING;
      }
      
      private function get scrollBuffer() : int
      {
         return _SafeStr_9126 ? SCROLL_BUFFER : SCROLL_BUFFER_MINIMAL;
      }
      
      public function clear() : void
      {
         if(!_SafeStr_2186)
         {
            return;
         }
         _ignoreListeners = true;
         var _loc2_:_SafeCls_5959 = tableItems.getListItemAt(0);
         var _loc3_:_SafeCls_5959 = tableItems.getListItemAt(tableItems.numListItems - 1);
         tableItems.removeListItems();
         _loc2_.height = 0;
         _loc3_.height = tableItems.height;
         tableItems.addListItem(_loc2_);
         tableItems.addListItem(_loc3_);
         _ignoreListeners = false;
         for each(var _loc1_ in _rowModels)
         {
            if(_loc1_.view != null)
            {
               recycleRowView(_loc1_.view);
               _loc1_.view = null;
            }
            _loc1_.dispose();
         }
         _rowModels = new Vector.<TableRowModel>();
         _SafeStr_7809 = new Dictionary();
         if(_SafeStr_6808 != null)
         {
            _SafeStr_6808 = null;
            if(_onRowSelectedCallback != null)
            {
               _onRowSelectedCallback(null);
            }
         }
         if(_SafeStr_6866 != null)
         {
            _SafeStr_6866 = null;
            if(_onRowHoverCallback != null)
            {
               _onRowHoverCallback(null);
            }
         }
         itemListAmountChanged();
      }
      
      public function resetScrollingNextUpdate() : void
      {
         _needScrollReset = true;
      }
      
      private function recycleRowView(param1:TableRowView) : void
      {
         param1.recycle();
         _SafeStr_8720.push(param1);
      }
      
      private function createOrReuseTableRowView(param1:TableRowModel) : TableRowView
      {
         var _loc2_:TableRowView = null;
         if(_SafeStr_8720.length > 0)
         {
            _loc2_ = _SafeStr_8720.pop();
            _loc2_.reuse(param1);
            _loc2_.updateWidth();
         }
         else
         {
            _loc2_ = new TableRowView(this,param1);
         }
         return _loc2_;
      }
      
      private function itemListAmountChanged() : void
      {
         onScrollBarVisibilityMayHaveChanged();
         updateEmptyText();
      }
      
      private function onScrollBarVisibilityMayHaveChanged() : void
      {
         var _loc1_:Boolean = _SafeStr_8854;
         _SafeStr_8854 = tableItems.isScrollBarVisible;
         if(_loc1_ != _SafeStr_8854)
         {
            resizeHorizontally();
         }
      }
      
      public function resizeHorizontally() : void
      {
         var _loc3_:int = 0;
         var _loc4_:ITextWindow = null;
         _container.width = _parent.width;
         _SafeStr_7121.width = rowWidth;
         _SafeStr_7699.width = rowWidth;
         var _loc2_:int = _SafeStr_7121.numListItems;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _SafeStr_7121.getListItemAt(_loc3_) as ITextWindow;
            _loc4_.width = getCellWidth(_SafeStr_6941[_loc3_].id);
            _loc3_++;
         }
         for each(var _loc1_ in _rowModels)
         {
            if(_loc1_.view != null)
            {
               _loc1_.view.updateWidth();
            }
         }
      }
      
      public function getColumnById(param1:String) : TableColumn
      {
         for each(var _loc2_ in _SafeStr_6941)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getRowForObject(param1:ITableObject) : TableRowModel
      {
         return _SafeStr_7809[param1.identifier];
      }
      
      public function getIndexOfObject(param1:ITableObject) : int
      {
         if(param1 == null)
         {
            return -1;
         }
         var _loc2_:TableRowModel = getRowForObject(param1);
         if(_loc2_ == null)
         {
            return -1;
         }
         return _loc2_.i;
      }
      
      public function getObjectByIndex(param1:int) : ITableObject
      {
         if(param1 < 0 || param1 >= _rowModels.length)
         {
            return null;
         }
         return _rowModels[param1].object;
      }
      
      public function trySelect(param1:ITableObject, param2:Boolean = false) : void
      {
         var _loc4_:TableRowModel = null;
         if(_onRowClickedCallback && param2)
         {
            _onRowClickedCallback(param1);
         }
         if(!_canSelect)
         {
            return;
         }
         if(_SafeStr_6808 != null && param1 != null && _SafeStr_6808.object == param1)
         {
            return;
         }
         if(_SafeStr_6808 != null)
         {
            _SafeStr_6808.selected = false;
            _SafeStr_6808 = null;
            var _loc3_:Boolean = true;
         }
         if(param1 != null)
         {
            _loc4_ = getRowForObject(param1);
            if(_loc4_ != null)
            {
               _loc4_.selected = true;
               _SafeStr_6808 = _loc4_;
               _loc3_ = true;
            }
         }
      }
      
      internal function onHover(param1:ITableObject) : void
      {
         var _loc3_:TableRowModel = null;
         if(_SafeStr_6866 != null && param1 != null && _SafeStr_6866.object == param1)
         {
            return;
         }
         if(_SafeStr_6866 != null)
         {
            _SafeStr_6866.hovered = false;
            _SafeStr_6866 = null;
            var _loc2_:Boolean = true;
         }
         if(param1 != null)
         {
            _loc3_ = getRowForObject(param1);
            if(_loc3_ != null)
            {
               _loc3_.hovered = true;
               _SafeStr_6866 = _loc3_;
               _loc2_ = true;
            }
         }
      }
      
      public function getGlobalRowRectangle(param1:ITableObject) : Rectangle
      {
         var _loc3_:TableRowModel = getRowForObject(param1);
         if(_loc3_ == null || _loc3_.view == null)
         {
            return null;
         }
         var _loc2_:Rectangle = new Rectangle();
         _loc3_.view.container.getGlobalRectangle(_loc2_);
         return _loc2_;
      }
      
      public function get selected() : ITableObject
      {
         if(_SafeStr_6808 == null)
         {
            return null;
         }
         return _SafeStr_6808.object;
      }
      
      public function get size() : int
      {
         return _rowModels.length;
      }
      
      internal function onEnterNewCellValue(param1:String, param2:ITableObject, param3:String) : void
      {
         if(_onCellEditCallback != null)
         {
            _onCellEditCallback(param2,param3,param1);
         }
      }
      
      public function get rowWidth() : int
      {
         return tableContents.width - (_SafeStr_8854 ? SCROLLBAR_OFFSET : 0);
      }
      
      public function getCellWidth(param1:String) : int
      {
         return rowWidth * getColumnById(param1).widthFactor;
      }
      
      public function get columns() : Vector.<TableColumn>
      {
         return _SafeStr_6941;
      }
      
      public function get rowTemplate() : IItemListWindow
      {
         return _SafeStr_7387;
      }
      
      public function get cellTemplate() : CellTemplate
      {
         return _SafeStr_9575;
      }
      
      public function set onRowSelectedCallback(param1:Function) : void
      {
         _onRowSelectedCallback = param1;
      }
      
      public function set onRowClickedCallback(param1:Function) : void
      {
         _onRowClickedCallback = param1;
      }
      
      public function set onRowHoveredCallback(param1:Function) : void
      {
         _onRowHoverCallback = param1;
      }
      
      public function set onCellEditCallback(param1:Function) : void
      {
         _onCellEditCallback = param1;
      }
      
      public function get rowCount() : int
      {
         return _rowModels.length;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_8600.dispose();
         _SafeStr_8600 = null;
         clear();
         _container.dispose();
         _parent = null;
         _SafeStr_7121 = null;
         _SafeStr_7699 = null;
         _SafeStr_8375.dispose();
         _SafeStr_8375 = null;
         _SafeStr_7387.dispose();
         _SafeStr_7387 = null;
         _SafeStr_6941 = null;
         _onRowHoverCallback = null;
         _onRowSelectedCallback = null;
         _onRowClickedCallback = null;
         _onCellEditCallback = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get border() : _SafeCls_6057
      {
         return _container.findChildByName("table_border") as _SafeCls_6057;
      }
      
      private function get tableContents() : IItemListWindow
      {
         return _container.findChildByName("table_contents") as IItemListWindow;
      }
      
      private function get tableItems() : IScrollableListWindow
      {
         return _container.findChildByName("table_items") as IScrollableListWindow;
      }
      
      private function get emptyTextContainer() : _SafeCls_5986
      {
         return _container.findChildByName("empty_container") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6083 = "_-Y1Z"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_6808 = "_-Ax"
 * @identifier _SafeStr_6866 = "_-eD"
 * @identifier _SafeStr_6941 = "_-42P"
 * @identifier _SafeStr_7121 = "_-mw"
 * @identifier _SafeStr_7387 = "_-72O"
 * @identifier _SafeStr_7699 = "_-423"
 * @identifier _SafeStr_7809 = "_-Np"
 * @identifier _SafeStr_8375 = "_-ph"
 * @identifier _SafeStr_8600 = "_-ws"
 * @identifier _SafeStr_8720 = "_-I2X"
 * @identifier _SafeStr_8854 = "_-c1k"
 * @identifier _SafeStr_9126 = "_-r1t"
 * @identifier _SafeStr_9163 = "_-L1M"
 * @identifier _SafeStr_9575 = "_-G27"
 */
