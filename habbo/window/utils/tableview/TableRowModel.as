package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public class TableRowModel implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6981:ITableObject;
      
      private var _SafeStr_8133:int;
      
      private var _selected:Boolean = false;
      
      private var _SafeStr_8115:Boolean = false;
      
      private var _hasFocus:Boolean = false;
      
      private var _SafeStr_6543:TableRowView;
      
      public function TableRowModel(param1:ITableObject, param2:int)
      {
         super();
         _SafeStr_6981 = param1;
         _SafeStr_8133 = param2;
      }
      
      public function set index(param1:int) : void
      {
         _SafeStr_8133 = param1;
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.indexUpdated();
         }
      }
      
      public function update(param1:ITableObject) : void
      {
         if(!param1.isUpdated(_SafeStr_6981))
         {
            _SafeStr_6981 = param1;
            return;
         }
         var _loc2_:ITableObject = _SafeStr_6981;
         _SafeStr_6981 = param1;
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.objectUpdated(_loc2_,param1);
         }
      }
      
      public function set hasFocus(param1:Boolean) : void
      {
         _hasFocus = param1;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.selectedUpdated();
         }
      }
      
      public function set hovered(param1:Boolean) : void
      {
         _SafeStr_8115 = param1;
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.hovereddUpdated();
         }
      }
      
      public function set view(param1:TableRowView) : void
      {
         _SafeStr_6543 = param1;
      }
      
      public function get object() : ITableObject
      {
         return _SafeStr_6981;
      }
      
      public function get i() : int
      {
         return _SafeStr_8133;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get hovered() : Boolean
      {
         return _SafeStr_8115;
      }
      
      public function get hasFocus() : Boolean
      {
         return _hasFocus;
      }
      
      public function get view() : TableRowView
      {
         return _SafeStr_6543;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_6981 = null;
         _SafeStr_8133 = 0;
         _selected = false;
         _SafeStr_8115 = false;
         _hasFocus = false;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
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
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6981 = "_-92S"
 * @identifier _SafeStr_8115 = "_-X16"
 * @identifier _SafeStr_8133 = "_-n5"
 */
