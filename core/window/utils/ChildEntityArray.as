package com.sulake.core.window.utils
{
   public class ChildEntityArray extends _SafeCls_6476 implements IChildEntityArray
   {
      
      public function ChildEntityArray()
      {
         super();
      }
      
      public function removeChild(param1:_SafeCls_6111) : _SafeCls_6111
      {
         var _loc2_:int = int(_SafeStr_2133.indexOf(param1));
         if(_loc2_ < 0)
         {
            return null;
         }
         _SafeStr_2133.splice(_loc2_,1);
         return param1;
      }
      
      public function addChild(param1:_SafeCls_6111) : _SafeCls_6111
      {
         _SafeStr_2133.push(param1);
         return param1;
      }
      
      public function addChildAt(param1:_SafeCls_6111, param2:int) : _SafeCls_6111
      {
         _SafeStr_2133.splice(param2,0,param1);
         return param1;
      }
      
      public function removeChildAt(param1:int) : _SafeCls_6111
      {
         var _loc2_:_SafeCls_6111 = _SafeStr_2133[param1];
         if(_loc2_ != null)
         {
            _SafeStr_2133.splice(param1,1);
            return _loc2_;
         }
         return null;
      }
      
      public function setChildIndex(param1:_SafeCls_6111, param2:int) : void
      {
         var _loc3_:int = int(_SafeStr_2133.indexOf(param1));
         if(_loc3_ > -1 && param2 != _loc3_)
         {
            _SafeStr_2133.splice(_loc3_,1);
            _SafeStr_2133.splice(param2,0,param1);
         }
      }
      
      public function swapChildren(param1:_SafeCls_6111, param2:_SafeCls_6111) : void
      {
         var _loc3_:* = 0;
         var _loc6_:* = 0;
         var _loc5_:* = null;
         var _loc4_:* = 0;
         if(param1 != null && param2 != null && param1 != param2)
         {
            _loc3_ = int(_SafeStr_2133.indexOf(param1));
            if(_loc3_ < 0)
            {
               return;
            }
            _loc6_ = int(_SafeStr_2133.indexOf(param2));
            if(_loc6_ < 0)
            {
               return;
            }
            if(_loc6_ < _loc3_)
            {
               _loc5_ = param1;
               param1 = param2;
               param2 = _loc5_;
               _loc4_ = _loc3_;
               _loc3_ = _loc6_;
               _loc6_ = _loc4_;
            }
            _SafeStr_2133.splice(_loc6_,1);
            _SafeStr_2133.splice(_loc3_,1);
            _SafeStr_2133.splice(_loc3_,0,param2);
            _SafeStr_2133.splice(_loc6_,0,param1);
         }
      }
      
      public function swapChildrenAt(param1:int, param2:int) : void
      {
         swapChildren(_SafeStr_2133[param1],_SafeStr_2133[param2]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6111 = "_-cj"
 * @identifier _SafeCls_6476 = "_-d1g"
 * @identifier _SafeStr_2133 = "_-B0"
 */
