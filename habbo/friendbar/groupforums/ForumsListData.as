package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_2080;
   import _SafePkg_1450._SafeCls_1878;
   
   public class ForumsListData
   {
      
      private var _SafeStr_3672:int;
      
      private var _totalAmount:int;
      
      private var _SafeStr_2743:int;
      
      private var _forums:Array;
      
      public function ForumsListData(param1:_SafeCls_1878)
      {
         super();
         _SafeStr_3672 = param1.listCode;
         _totalAmount = param1.totalAmount;
         _SafeStr_2743 = param1.startIndex;
         _forums = param1.forums;
      }
      
      public function get listCode() : int
      {
         return _SafeStr_3672;
      }
      
      public function get totalAmount() : int
      {
         return _totalAmount;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_2743;
      }
      
      public function get forums() : Array
      {
         return _forums;
      }
      
      public function get unreadForumsCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_2080 = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _forums.length)
         {
            _loc1_ = _forums[_loc3_];
            if(_loc1_.unreadMessages > 0)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getForumData(param1:int) : _SafeCls_2080
      {
         for each(var _loc2_ in _forums)
         {
            if(_loc2_.groupId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function updateUnreadMessages(param1:_SafeCls_2080, param2:int) : void
      {
         var _loc3_:_SafeCls_2080 = getForumData(param1.groupId);
         if(_loc3_ != null)
         {
            _loc3_.updateFrom(param1);
            _loc3_.lastReadMessageId = param2;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1878 = "_-z1A"
 * @identifier _SafeCls_2080 = "_-PT"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2743 = "_-P1r"
 * @identifier _SafeStr_3672 = "_-F17"
 */
