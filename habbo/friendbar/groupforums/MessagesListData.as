package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_1985;
   import flash.utils.Dictionary;
   
   public class MessagesListData
   {
      
      private var _SafeStr_2392:int;
      
      private var _SafeStr_2743:int;
      
      private var _SafeStr_2225:int;
      
      private var _SafeStr_2387:Array;
      
      private var _SafeStr_9236:Dictionary;
      
      public function MessagesListData(param1:int, param2:int, param3:int, param4:Array)
      {
         super();
         _SafeStr_2392 = param1;
         _SafeStr_2743 = param3;
         _SafeStr_2225 = param2;
         _SafeStr_2387 = param4;
         _SafeStr_9236 = new Dictionary();
         var _loc5_:int = 0;
         while(0 < param4.length)
         {
            var _loc6_:_SafeCls_1985 = param4[0];
            _SafeStr_9236[null.messageId] = null;
            _loc5_++;
         }
      }
      
      public function get threadId() : int
      {
         return _SafeStr_2392;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_2743;
      }
      
      public function get totalMessages() : int
      {
         return _SafeStr_2225;
      }
      
      public function get messages() : Array
      {
         return _SafeStr_2387;
      }
      
      public function get messagesById() : Dictionary
      {
         return _SafeStr_9236;
      }
      
      public function get size() : int
      {
         return _SafeStr_2387.length;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1985 = "_-326"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2225 = "_-tn"
 * @identifier _SafeStr_2387 = "_-42D"
 * @identifier _SafeStr_2392 = "_-L2W"
 * @identifier _SafeStr_2743 = "_-P1r"
 * @identifier _SafeStr_9236 = "_-h1h"
 */
