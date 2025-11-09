package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.utils._SafeCls_6020;
   
   public class TableRowView implements _SafeCls_47
   {
      
      private static var _SafeStr_10158:uint = 12116732;
      
      private static var _SafeStr_10238:uint = 13750737;
      
      private static var _SafeStr_10220:uint = 15395562;
      
      private static var _SafeStr_10176:uint = 16382457;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7049:TableView;
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_7457:Vector.<TableCellView>;
      
      private var _SafeStr_6558:TableRowModel;
      
      public function TableRowView(param1:TableView, param2:TableRowModel)
      {
         super();
         _SafeStr_7049 = param1;
         _SafeStr_6558 = param2;
         _container = param1.rowTemplate.clone() as IItemListWindow;
         _SafeStr_7457 = new Vector.<TableCellView>();
         updateWidth();
         for each(var _loc4_ in param1.columns)
         {
            var _loc5_:TableCell = object.getTableCell(_loc4_.id);
            var _loc3_:TableCellView = new TableCellView(param1,this,_loc4_.id,null);
            _SafeStr_7457.push(null);
            _container.addListItem(null.container);
         }
         updateColor();
         _container.addEventListener("WME_DOWN",onDown);
         _container.addEventListener("WME_OVER",onHoverOver);
         _container.addEventListener("WME_OUT",onHoverOut);
         _container.addEventListener("WME_CLICK_AWAY",onClickAway);
      }
      
      private static function windowIsChild(param1:_SafeCls_5959, param2:_SafeCls_5959) : Boolean
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc4_:int = 0;
         if(param1 == param2)
         {
            return true;
         }
         if(param1 is _SafeCls_5986 || param1 is IItemListWindow || param1 is ISelectorWindow)
         {
            if(param1 is _SafeCls_6020)
            {
               for each(var _loc5_ in (param1 as _SafeCls_6020).children)
               {
                  if(windowIsChild(_loc5_,param2))
                  {
                     return true;
                  }
               }
            }
            else if(param1 is _SafeCls_5986)
            {
               _loc3_ = param1 as _SafeCls_5986;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.numChildren)
               {
                  if(windowIsChild(_loc3_.getChildAt(_loc4_),param2))
                  {
                     return true;
                  }
                  _loc4_++;
               }
            }
         }
         return false;
      }
      
      public function indexUpdated() : void
      {
         updateColor();
      }
      
      public function objectUpdated(param1:ITableObject, param2:ITableObject) : void
      {
         var _loc5_:int = 0;
         for each(var _loc4_ in _SafeStr_7049.columns)
         {
            if(param2.isPropertyUpdated(_loc4_.id,param1))
            {
               var _loc6_:TableCell = param2.getTableCell(_loc4_.id);
               var _loc3_:TableCellView = _SafeStr_7457[_loc5_];
               null.update(null);
            }
            _loc5_ += 1;
         }
      }
      
      public function reuse(param1:TableRowModel) : void
      {
         _SafeStr_6558 = param1;
         var _loc4_:int = 0;
         for each(var _loc3_ in _SafeStr_7049.columns)
         {
            var _loc5_:TableCell = object.getTableCell(_loc3_.id);
            var _loc2_:TableCellView = _SafeStr_7457[_loc4_];
            null.reuse(null);
            _loc4_ += 1;
         }
         updateColor();
      }
      
      public function updateWidth() : void
      {
         if(container.width == _SafeStr_7049.rowWidth)
         {
            return;
         }
         container.width = _SafeStr_7049.rowWidth;
         for each(var _loc1_ in _SafeStr_7457)
         {
            _loc1_.updateWidth();
         }
      }
      
      private function updateColor() : void
      {
         var _loc1_:* = 0;
         if(_SafeStr_6558 == null)
         {
            return;
         }
         if(_SafeStr_6558.selected)
         {
            if(_SafeStr_6558.hasFocus)
            {
               _loc1_ = _SafeStr_10158;
            }
            else
            {
               _loc1_ = _SafeStr_10238;
            }
         }
         else
         {
            _loc1_ = _SafeStr_6558.i % 2 == 0 ? _SafeStr_10220 : _SafeStr_10176;
         }
         _container.color = 0xFF000000 ^ _loc1_;
      }
      
      internal function onDown(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         _SafeStr_6558.hasFocus = true;
         _SafeStr_7049.trySelect(object,true);
         updateColor();
      }
      
      internal function onHoverOver(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         if(!_SafeStr_6558.hovered)
         {
            _SafeStr_7049.onHover(object);
         }
      }
      
      internal function onHoverOut(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         if(_SafeStr_6558.hovered)
         {
            _SafeStr_7049.onHover(null);
         }
      }
      
      internal function onClickAway(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         _SafeStr_6558.hasFocus = windowIsChild(_container,param1.related);
         updateColor();
      }
      
      public function selectedUpdated() : void
      {
         updateColor();
      }
      
      public function hovereddUpdated() : void
      {
      }
      
      public function get object() : ITableObject
      {
         return _SafeStr_6558?.object;
      }
      
      public function get container() : IItemListWindow
      {
         return _container;
      }
      
      public function recycle() : void
      {
         for each(var _loc1_ in _SafeStr_7457)
         {
            _loc1_.recycle();
         }
         _SafeStr_6558 = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_7457)
         {
            _loc1_.dispose();
         }
         _SafeStr_7457 = null;
         _container.dispose();
         _container = null;
         _disposed = true;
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
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6020 = "_-xl"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7049 = "_-q1P"
 * @identifier _SafeStr_7457 = "_-62w"
 * @identifier _SafeStr_10158 = "_-D2m"
 * @identifier _SafeStr_10176 = "_-Ou"
 * @identifier _SafeStr_10220 = "_-U13"
 * @identifier _SafeStr_10238 = "_-O2Q"
 */
