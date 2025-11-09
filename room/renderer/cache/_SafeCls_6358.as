package com.sulake.room.renderer.cache
{
   import com.sulake.room.renderer.utils._SafeCls_6341;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6358
   {
      
      private var _SafeStr_6664:Array = [];
      
      private var _updateId1:int = -1;
      
      private var _updateId2:int = -1;
      
      private var _SafeStr_9088:Boolean = false;
      
      public function _SafeCls_6358()
      {
         super();
      }
      
      public function get spriteCount() : int
      {
         return _SafeStr_6664.length;
      }
      
      public function get isEmpty() : Boolean
      {
         return _SafeStr_9088;
      }
      
      public function dispose() : void
      {
         setSpriteCount(0);
      }
      
      public function addSprite(param1:_SafeCls_6341) : void
      {
         _SafeStr_6664.push(param1);
      }
      
      public function getSprite(param1:int) : _SafeCls_6341
      {
         return _SafeStr_6664[param1];
      }
      
      public function get sprites() : Array
      {
         return _SafeStr_6664;
      }
      
      public function needsUpdate(param1:int, param2:int) : Boolean
      {
         if(param1 != _updateId1 || param2 != _updateId2)
         {
            _updateId1 = param1;
            _updateId2 = param2;
            return true;
         }
         return false;
      }
      
      public function setSpriteCount(param1:int) : void
      {
         var _loc3_:* = 0;
         var _loc2_:_SafeCls_6341 = null;
         if(param1 < _SafeStr_6664.length)
         {
            _loc3_ = param1;
            while(_loc3_ < _SafeStr_6664.length)
            {
               _loc2_ = _SafeStr_6664[_loc3_];
               if(_loc2_)
               {
                  _loc2_.dispose();
               }
               _loc3_++;
            }
            _SafeStr_6664.splice(param1,_SafeStr_6664.length - param1);
         }
         if(_SafeStr_6664.length == 0)
         {
            _SafeStr_9088 = true;
         }
         else
         {
            _SafeStr_9088 = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6341 = "_-8y"
 * @identifier _SafeCls_6358 = "_-K1t"
 * @identifier _SafeStr_6664 = "_-62R"
 * @identifier _SafeStr_9088 = "_-Yn"
 */
