package com.sulake.core.window.iterators
{
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.SelectorController;
   import com.sulake.core.window.utils.IIterator;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public class SelectorIterator extends Proxy implements IIterator
   {
      
      private var _SafeStr_7101:SelectorController;
      
      public function SelectorIterator(param1:SelectorController)
      {
         super();
         _SafeStr_7101 = param1;
      }
      
      public function get length() : uint
      {
         return _SafeStr_7101.numSelectables;
      }
      
      public function indexOf(param1:*) : int
      {
         return _SafeStr_7101.getSelectableIndex(param1);
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         return _SafeStr_7101.getChildAt(param1);
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ISelectableWindow = param2 as ISelectableWindow;
         if(_loc3_)
         {
            _loc4_ = _SafeStr_7101.getSelectableIndex(_loc3_);
            if(_loc4_ == param1)
            {
               return;
            }
            if(_loc4_ > -1)
            {
               _SafeStr_7101.removeSelectable(_loc3_);
            }
            _SafeStr_7101.addSelectableAt(_loc3_,param1);
         }
         else
         {
            _loc4_ = _SafeStr_7101.getChildIndex(param2);
            if(_loc4_ == param1)
            {
               return;
            }
            if(_loc4_ > -1)
            {
               _SafeStr_7101.removeChild(_loc3_);
            }
            _SafeStr_7101.addChildAt(param2,param1);
         }
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < _SafeStr_7101.numSelectables ? param1 + 1 : 0;
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return _SafeStr_7101.getSelectableAt(uint(param1) - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7101 = "_-I1J"
 */
