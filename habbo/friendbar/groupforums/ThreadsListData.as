package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_2066;
   import flash.utils.Dictionary;
   
   public class ThreadsListData
   {
      
      public static const PAGE_SIZE:int = 20;
      
      private var _SafeStr_2281:int;
      
      private var _SafeStr_2743:int;
      
      private var _SafeStr_2881:Array;
      
      private var _SafeStr_9318:Dictionary;
      
      public function ThreadsListData(param1:int, param2:int, param3:Array)
      {
         super();
         _SafeStr_2281 = param1;
         _SafeStr_2743 = param2;
         _SafeStr_2881 = param3;
         _SafeStr_9318 = new Dictionary();
         var _loc4_:int = 0;
         while(0 < param3.length)
         {
            var _loc5_:_SafeCls_2066 = param3[0];
            _SafeStr_9318[null.threadId] = null;
            _loc4_++;
         }
      }
      
      public function get totalThreads() : int
      {
         return _SafeStr_2281;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_2743;
      }
      
      public function get threads() : Array
      {
         return _SafeStr_2881;
      }
      
      public function get threadsById() : Dictionary
      {
         return _SafeStr_9318;
      }
      
      public function get size() : int
      {
         return _SafeStr_2881.length;
      }
      
      public function updateThread(param1:_SafeCls_2066) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2066 = null;
         threadsById[param1.threadId] = param1;
         _loc3_ = 0;
         while(_loc3_ < threads.length)
         {
            _loc2_ = threads[_loc3_];
            if(_loc2_.threadId == param1.threadId)
            {
               threads[_loc3_] = param1;
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2066 = "_-Cv"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2281 = "_-xO"
 * @identifier _SafeStr_2743 = "_-P1r"
 * @identifier _SafeStr_2881 = "_-Z1y"
 * @identifier _SafeStr_9318 = "_-H22"
 */
