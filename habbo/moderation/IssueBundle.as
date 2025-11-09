package com.sulake.habbo.moderation
{
   import _SafePkg_1374._SafeCls_2046;
   import com.sulake.core.utils._SafeCls_58;
   
   public class IssueBundle
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2429:_SafeCls_58;
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_3244:int = 0;
      
      private var _pickerName:String = "";
      
      private var _SafeStr_3093:int;
      
      private var _SafeStr_3490:int;
      
      private var _SafeStr_2559:int = 0;
      
      private var _SafeStr_2868:int = 0;
      
      private var _SafeStr_7533:_SafeCls_2046 = null;
      
      private var _highestPriorityIssue:_SafeCls_2046 = null;
      
      public function IssueBundle(param1:int, param2:_SafeCls_2046)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2429 = new _SafeCls_58();
         _SafeStr_2288 = param2.state;
         _SafeStr_3244 = param2.pickerUserId;
         _pickerName = param2.pickerUserName;
         _SafeStr_3093 = param2.reportedUserId;
         _SafeStr_3490 = param2.groupingId;
         addIssue(param2);
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get issues() : Array
      {
         return _SafeStr_2429.getValues();
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get pickerUserId() : int
      {
         return _SafeStr_3244;
      }
      
      public function get pickerName() : String
      {
         return _pickerName;
      }
      
      public function matches(param1:_SafeCls_2046, param2:Boolean = false) : Boolean
      {
         if(_SafeStr_3490 == 0 || param1.groupingId == 0)
         {
            return false;
         }
         if(_SafeStr_3490 != param1.groupingId || _SafeStr_3093 != param1.reportedUserId)
         {
            return false;
         }
         if(!param2)
         {
            if(state != param1.state)
            {
               return false;
            }
            if(pickerUserId != param1.pickerUserId)
            {
               return false;
            }
         }
         return true;
      }
      
      public function contains(param1:int) : Boolean
      {
         if(_SafeStr_2429 == null)
         {
            return false;
         }
         return _SafeStr_2429.getKeys().indexOf(param1) > -1;
      }
      
      public function updateIssue(param1:_SafeCls_2046) : void
      {
         removeIssue(param1.issueId);
         addIssue(param1);
      }
      
      private function addIssue(param1:_SafeCls_2046) : void
      {
         _SafeStr_2429.add(param1.issueId,param1);
         _SafeStr_2868 = param1.issueAgeInMilliseconds;
         if(param1.message != null && param1.message != "")
         {
            _SafeStr_2559 = _SafeStr_2559 + 1;
         }
         if(_SafeStr_7533 == null || param1.issueAgeInMilliseconds > _SafeStr_7533.issueAgeInMilliseconds)
         {
            _SafeStr_7533 = param1;
         }
         _highestPriorityIssue = null;
         getHighestPriorityIssue();
      }
      
      public function removeIssue(param1:int) : _SafeCls_2046
      {
         var _loc2_:_SafeCls_2046 = _SafeStr_2429.remove(param1) as _SafeCls_2046;
         if(_loc2_ != null)
         {
            if(_loc2_.message != null && _loc2_.message != "")
            {
               _SafeStr_2559 = _SafeStr_2559 - 1;
            }
            if(_SafeStr_7533 == _loc2_)
            {
               _SafeStr_7533 = null;
            }
            if(_highestPriorityIssue == _loc2_)
            {
               _highestPriorityIssue = null;
            }
         }
         return _loc2_;
      }
      
      public function get highestPriority() : int
      {
         if(_highestPriorityIssue == null)
         {
            getHighestPriorityIssue();
         }
         if(_highestPriorityIssue != null)
         {
            return _highestPriorityIssue.priority;
         }
         return 0;
      }
      
      public function getHighestPriorityIssue() : _SafeCls_2046
      {
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_2046 = null;
         var _loc5_:Boolean = false;
         if(_highestPriorityIssue == null)
         {
            if(_SafeStr_2429 == null || _SafeStr_2429.length < 1)
            {
               return null;
            }
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_2429.length)
            {
               _loc1_ = _SafeStr_2429.getWithIndex(_loc2_);
               _loc5_ = _loc1_.reportedCategoryId > 0 && _loc1_.reportedCategoryId < 100;
               if(_loc5_)
               {
                  if(_loc4_ == null || _loc4_.priority > _loc1_.priority)
                  {
                     _loc4_ = _loc1_;
                  }
               }
               else if(_loc3_ == null || _loc3_.priority > _loc1_.priority)
               {
                  _loc3_ = _loc1_;
               }
               _loc2_++;
            }
            if(_loc4_ != null)
            {
               _highestPriorityIssue = _loc4_;
            }
            else
            {
               _highestPriorityIssue = _loc3_;
            }
         }
         return _highestPriorityIssue;
      }
      
      public function getIssueCount() : int
      {
         if(_SafeStr_2429 == null)
         {
            return 0;
         }
         return _SafeStr_2429.length;
      }
      
      public function getIssueIds() : Array
      {
         if(_SafeStr_2429 == null)
         {
            return [];
         }
         return _SafeStr_2429.getKeys();
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_3093;
      }
      
      public function getMessageCount() : int
      {
         return _SafeStr_2559;
      }
      
      public function get issueAgeInMilliseconds() : int
      {
         return _SafeStr_2868;
      }
      
      public function getOpenTime(param1:int) : String
      {
         var _loc2_:* = null;
         var _loc3_:* = _SafeStr_7533;
         if(_loc3_ == null)
         {
            for each(_loc2_ in _SafeStr_2429)
            {
               if(_loc3_ == null || _loc2_.issueAgeInMilliseconds > _loc3_.issueAgeInMilliseconds)
               {
                  _loc3_ = _loc2_;
               }
            }
            _SafeStr_7533 = _loc3_;
         }
         if(_loc3_ != null)
         {
            return _loc3_.getOpenTime(param1);
         }
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2429 = "_-O2M"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2559 = "_-k1n"
 * @identifier _SafeStr_2868 = "_-eI"
 * @identifier _SafeStr_3093 = "_-v1M"
 * @identifier _SafeStr_3244 = "_-F1H"
 * @identifier _SafeStr_3490 = "_-oz"
 * @identifier _SafeStr_7533 = "_-8F"
 */
