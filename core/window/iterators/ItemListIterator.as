package com.sulake.core.window.iterators
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ItemListController;
   import com.sulake.core.window.utils.IIterator;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public class ItemListIterator extends Proxy implements IIterator
   {
      
      private var _SafeStr_7101:ItemListController;
      
      public function ItemListIterator(param1:ItemListController)
      {
         super();
         _SafeStr_7101 = param1;
      }
      
      public function get length() : uint
      {
         return _SafeStr_7101.numListItems;
      }
      
      public function indexOf(param1:*) : int
      {
         return _SafeStr_7101.getListItemIndex(param1);
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         return _SafeStr_7101.getListItemAt(param1);
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         _loc3_ = param2 as _SafeCls_5959;
         var _loc4_:int = _SafeStr_7101.getListItemIndex(_loc3_);
         if(_loc4_ == param1)
         {
            return;
         }
         if(_loc4_ > -1)
         {
            _SafeStr_7101.removeListItem(_loc3_);
         }
         _SafeStr_7101.addListItemAt(_loc3_,param1);
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < _SafeStr_7101.numListItems ? param1 + 1 : 0;
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return _SafeStr_7101.getListItemAt(uint(param1) - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_7101 = "_-I1J"
 */
