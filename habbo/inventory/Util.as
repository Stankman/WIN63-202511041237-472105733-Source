package com.sulake.habbo.inventory
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.utils._SafeCls_6020;
   
   public class Util
   {
      
      public function Util()
      {
         super();
      }
      
      public static function disableButton(param1:_SafeCls_5959, param2:Boolean) : void
      {
         if(param2)
         {
            param1.disable();
         }
         else
         {
            param1.enable();
         }
      }
      
      public static function disableSection(param1:_SafeCls_5959, param2:Boolean = true) : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc4_:int = 0;
         if(param1.tags.indexOf("DO_NOT_DISABLE") != -1)
         {
            return;
         }
         var _loc5_:Number = param2 ? 0.5 : 1;
         if(!(param1 is _SafeCls_5973))
         {
            if(param1 is _SafeCls_5986 || param1 is IItemListWindow || param1 is ISelectorWindow)
            {
               if(param1 is _SafeCls_6020)
               {
                  for each(var _loc6_ in (param1 as _SafeCls_6020).children)
                  {
                     disableSection(_loc6_,param2);
                  }
               }
               else if(param1 is _SafeCls_5986)
               {
                  _loc3_ = param1 as _SafeCls_5986;
                  _loc4_ = 0;
                  while(_loc4_ < _loc3_.numChildren)
                  {
                     disableSection(_loc3_.getChildAt(_loc4_),param2);
                     _loc4_++;
                  }
               }
            }
            else
            {
               param1.blend = _loc5_;
            }
         }
         if(param2)
         {
            param1.disable();
         }
         else
         {
            param1.enable();
         }
      }
      
      public static function moveAllChildrenToColumn(param1:_SafeCls_5986, param2:int, param3:Boolean = false, param4:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_5959 = null;
         _loc5_ = 0;
         while(_loc5_ < param1.numChildren)
         {
            _loc6_ = param1.getChildAt(_loc5_);
            if(_loc6_ != null && _loc6_.visible && _loc6_.height > 0)
            {
               if(param4 < _loc6_.y && param3)
               {
                  param4 = _loc6_.y;
               }
               else
               {
                  _loc6_.y = param4;
               }
               param4 += _loc6_.height + param2;
            }
            _loc5_++;
         }
      }
      
      public static function getLowestPoint(param1:_SafeCls_5986) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_5959 = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible && _loc4_.height > 0)
            {
               _loc3_ = Math.max(_loc3_,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6020 = "_-xl"
 */
