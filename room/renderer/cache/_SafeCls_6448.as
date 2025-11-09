package com.sulake.room.renderer.cache
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.renderer.utils._SafeCls_6456;
   import flash.display.BitmapData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6448
   {
      
      private var _SafeStr_7113:_SafeCls_58;
      
      private var _SafeStr_7383:int = 0;
      
      private var _SafeStr_7675:int = 0;
      
      private var _SafeStr_9296:int = 0;
      
      private var _SafeStr_8634:int = 0;
      
      public function _SafeCls_6448(param1:int, param2:int, param3:int = 1)
      {
         super();
         _SafeStr_7113 = new _SafeCls_58();
         _SafeStr_7675 = param1 * 1024 * 1024;
         _SafeStr_9296 = param2 * 1024 * 1024;
         _SafeStr_8634 = param3 * 1024 * 1024;
         if(_SafeStr_8634 < 0)
         {
            _SafeStr_8634 = 0;
         }
      }
      
      public function get memUsage() : int
      {
         return _SafeStr_7383;
      }
      
      public function get memLimit() : int
      {
         return _SafeStr_7675;
      }
      
      public function dispose() : void
      {
         var _loc1_:Array = null;
         if(_SafeStr_7113 != null)
         {
            _loc1_ = _SafeStr_7113.getKeys();
            for each(var _loc2_ in _loc1_)
            {
               if(!removeItem(_loc2_))
               {
                  _SafeCls_48.log("Failed to remove item " + _loc2_ + " from room canvas bitmap cache!");
               }
            }
            _SafeStr_7113.dispose();
            _SafeStr_7113 = null;
         }
      }
      
      public function compress() : void
      {
         var _loc1_:Array = null;
         var _loc2_:_SafeCls_6491 = null;
         var _loc3_:int = 0;
         if(memUsage > memLimit)
         {
            _loc1_ = _SafeStr_7113.getValues();
            _loc1_.sortOn("useCount",16);
            _loc1_.reverse();
            _loc3_ = _loc1_.length - 1;
            while(_loc3_ >= 0)
            {
               _loc2_ = _loc1_[_loc3_] as _SafeCls_6491;
               if(_loc2_.useCount > 1)
               {
                  break;
               }
               removeItem(_loc2_.name);
               _loc3_--;
            }
            increaseMemoryLimit();
         }
      }
      
      private function increaseMemoryLimit() : void
      {
         _SafeStr_7675 += _SafeStr_8634;
         if(_SafeStr_7675 > _SafeStr_9296)
         {
            _SafeStr_7675 = _SafeStr_9296;
         }
      }
      
      private function removeItem(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:_SafeCls_6491 = _SafeStr_7113.getValue(param1) as _SafeCls_6491;
         if(_loc2_ != null)
         {
            if(_loc2_.useCount <= 1)
            {
               _SafeStr_7113.remove(_loc2_.name);
               _SafeStr_7383 -= _loc2_.memUsage;
               _loc2_.dispose();
               return true;
            }
            return false;
         }
         return false;
      }
      
      public function getBitmapData(param1:String) : _SafeCls_6456
      {
         var _loc2_:_SafeCls_6491 = _SafeStr_7113.getValue(param1) as _SafeCls_6491;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.bitmapData;
      }
      
      public function addBitmapData(param1:String, param2:_SafeCls_6456) : void
      {
         var _loc4_:BitmapData = null;
         if(param2 == null || param2.width <= 0 || param2.height <= 0)
         {
            return;
         }
         var _loc3_:_SafeCls_6491 = _SafeStr_7113.getValue(param1) as _SafeCls_6491;
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.bitmapData;
            if(_loc4_ != null)
            {
               _SafeStr_7383 -= _loc4_.width * _loc4_.height * 4;
            }
            _loc3_.bitmapData = param2;
         }
         else
         {
            _loc3_ = new _SafeCls_6491(param2,param1);
            _SafeStr_7113.add(param1,_loc3_);
         }
         _SafeStr_7383 += param2.width * param2.height * 4;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6448 = "_-91v"
 * @identifier _SafeCls_6456 = "_-dg"
 * @identifier _SafeCls_6491 = "_-N2A"
 * @identifier _SafeStr_7113 = "_-K2u"
 * @identifier _SafeStr_7383 = "_-B1"
 * @identifier _SafeStr_7675 = "_-D1t"
 * @identifier _SafeStr_8634 = "_-U0"
 * @identifier _SafeStr_9296 = "_-N2k"
 */
