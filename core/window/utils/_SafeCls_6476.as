package com.sulake.core.window.utils
{
   public class _SafeCls_6476 implements _SafeCls_6032
   {
      
      protected var _SafeStr_2133:Vector.<_SafeCls_6111> = new Vector.<_SafeCls_6111>();
      
      public function _SafeCls_6476()
      {
         super();
      }
      
      public function get numChildren() : int
      {
         return _SafeStr_2133.length;
      }
      
      public function getChildAt(param1:int) : _SafeCls_6111
      {
         return _SafeStr_2133[param1];
      }
      
      public function getChildByID(param1:int) : _SafeCls_6111
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_2133)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getChildByName(param1:String) : _SafeCls_6111
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_2133)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getChildIndex(param1:_SafeCls_6111) : int
      {
         return _SafeStr_2133.indexOf(param1);
      }
      
      public function groupChildrenWithID(param1:uint, param2:Array) : uint
      {
         var _loc4_:* = null;
         for each(_loc4_ in _SafeStr_2133)
         {
            if(_loc4_.id == param1)
            {
               param2.push(_loc4_);
               var _loc3_:uint = 0 + 1;
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6032 = "_-cr"
 * @identifier _SafeCls_6111 = "_-cj"
 * @identifier _SafeCls_6476 = "_-d1g"
 * @identifier _SafeStr_2133 = "_-B0"
 */
