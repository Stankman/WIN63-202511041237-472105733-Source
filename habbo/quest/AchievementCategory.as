package com.sulake.habbo.quest
{
   import _SafePkg_629._SafeCls_2048;
   
   public class AchievementCategory
   {
      
      private var _SafeStr_3163:String;
      
      private var _SafeStr_2433:Vector.<_SafeCls_2048> = new Vector.<_SafeCls_2048>(0);
      
      public function AchievementCategory(param1:String)
      {
         super();
         _SafeStr_3163 = param1;
      }
      
      public function add(param1:_SafeCls_2048) : void
      {
         _SafeStr_2433.push(param1);
      }
      
      public function update(param1:_SafeCls_2048) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2048 = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2433.length)
         {
            _loc2_ = _SafeStr_2433[_loc3_];
            if(_loc2_.achievementId == param1.achievementId)
            {
               _SafeStr_2433[_loc3_] = param1;
            }
            _loc3_++;
         }
      }
      
      public function getProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_2433)
         {
            _loc1_ += _loc2_.finalLevel ? _loc2_.level : _loc2_.level - 1;
         }
         return _loc1_;
      }
      
      public function getMaxProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_2433)
         {
            _loc1_ += _loc2_.levelCount;
         }
         return _loc1_;
      }
      
      public function get code() : String
      {
         return _SafeStr_3163;
      }
      
      public function get achievements() : Vector.<_SafeCls_2048>
      {
         return _SafeStr_2433;
      }
      
      public function visibleInList() : Boolean
      {
         return _SafeStr_3163 != "new";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2048 = "_-2b"
 * @identifier _SafePkg_629 = "_-31b"
 * @identifier _SafeStr_2433 = "_-m1b"
 * @identifier _SafeStr_3163 = "_-qn"
 */
