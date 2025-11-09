package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.friendlist.Util;
   
   public class FriendRequests
   {
      
      private var _SafeStr_7089:_SafeCls_6001;
      
      private var _SafeStr_2233:Array = [];
      
      private var _SafeStr_3476:int;
      
      private var _SafeStr_9662:int;
      
      public function FriendRequests(param1:_SafeCls_6001, param2:int, param3:int)
      {
         super();
         _SafeStr_7089 = param1;
         _SafeStr_3476 = param2;
         _SafeStr_9662 = param3;
      }
      
      public function clearAndUpdateView(param1:Boolean) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _SafeStr_2233)
         {
            if(!param1 || _loc2_.state != 1)
            {
               _loc3_.push(_loc2_);
            }
         }
         for each(var _loc4_ in _loc3_)
         {
            Util.remove(_SafeStr_2233,_loc4_);
            if(_SafeStr_7089.view != null)
            {
               _SafeStr_7089.view.removeRequest(_loc4_);
            }
            _loc4_.dispose();
         }
         refreshShading();
      }
      
      public function acceptFailed(param1:int) : void
      {
         var _loc2_:FriendRequest = getRequestByRequesterId(param1);
         if(_loc2_ == null)
         {
            _SafeCls_48.log("Failed to accept friend request from " + param1 + ", error retrieving the friendrequest.");
            return;
         }
         _loc2_.state = 4;
         _SafeStr_7089.view.refreshRequestEntry(_loc2_);
      }
      
      public function addRequest(param1:FriendRequest) : void
      {
         _SafeStr_2233.push(param1);
      }
      
      public function addRequestAndUpdateView(param1:FriendRequest) : void
      {
         _SafeStr_2233.push(param1);
         _SafeStr_7089.view.addRequest(param1);
      }
      
      public function getRequest(param1:int) : FriendRequest
      {
         for each(var _loc2_ in _SafeStr_2233)
         {
            if(_loc2_.requestId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getRequestByRequesterId(param1:int) : FriendRequest
      {
         for each(var _loc2_ in _SafeStr_2233)
         {
            if(_loc2_.requesterUserId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function refreshShading() : void
      {
         var _loc1_:* = true;
         for each(var _loc2_ in _SafeStr_2233)
         {
            _loc1_ = !_loc1_;
            _SafeStr_7089.view.refreshShading(_loc2_,_loc1_);
         }
      }
      
      public function getCountOfOpenRequests() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in requests)
         {
            if(_loc2_.state == 1)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function get requests() : Array
      {
         return _SafeStr_2233;
      }
      
      public function get limit() : int
      {
         return _SafeStr_3476;
      }
      
      public function get clubLimit() : int
      {
         return _SafeStr_9662;
      }
      
      public function set limit(param1:int) : void
      {
         _SafeStr_3476 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_6001 = "_-po"
 * @identifier _SafeStr_2233 = "_-rS"
 * @identifier _SafeStr_3476 = "_-D1q"
 * @identifier _SafeStr_7089 = "_-7C"
 * @identifier _SafeStr_9662 = "_-GP"
 */
