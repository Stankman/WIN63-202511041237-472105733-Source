package com.sulake.habbo.friendlist.domain
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   
   public class FriendCategory implements _SafeCls_47
   {
      
      public static const PAGE_SIZE:int = 100;
      
      public static const CATID_ONLINE:int = 0;
      
      public static const CATID_OFFLINE:int = -1;
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _open:Boolean;
      
      private var _SafeStr_3559:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7263:_SafeCls_58 = null;
      
      private var _SafeStr_9863:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_2781:int;
      
      private var _SafeStr_3352:String = "";
      
      public function FriendCategory(param1:int, param2:String)
      {
         super();
         _SafeStr_2485 = param1;
         _name = param2;
         _open = _SafeStr_2485 != -1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_6543 = null;
      }
      
      public function addFriend(param1:Friend) : void
      {
         removeFriend(param1.id);
         _SafeStr_3559.add(param1.id,param1);
         if(_SafeStr_7263 != null && acceptFilter(param1))
         {
            _SafeStr_7263.add(param1.id,param1);
         }
      }
      
      public function sort() : void
      {
         var _loc2_:Array = _SafeStr_3559.getValues();
         _loc2_.sortOn("name",1);
         _SafeStr_3559 = new _SafeCls_58();
         for each(var _loc1_ in _loc2_)
         {
            _SafeStr_3559.add(_loc1_.id,_loc1_);
         }
         updateFilteredFriends();
      }
      
      public function getSelectedFriends(param1:Array) : void
      {
         for each(var _loc2_ in _SafeStr_3559.getValues())
         {
            if(_loc2_.selected)
            {
               param1.push(_loc2_);
            }
         }
      }
      
      public function getFriendCount(param1:Boolean, param2:Boolean = false) : int
      {
         if(!param1 && !param2)
         {
            return _SafeStr_3559.length;
         }
         var _loc3_:int = 0;
         for each(var _loc4_ in _SafeStr_3559.getValues())
         {
            if((!param1 || _loc4_.online) && (!param2 || _loc4_.followingAllowed))
            {
               _loc3_ += 1;
            }
         }
         return _loc3_;
      }
      
      public function removeFriend(param1:int) : Friend
      {
         var _loc2_:Friend = _SafeStr_3559.remove(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         if(_SafeStr_7263 != null && acceptFilter(_loc2_))
         {
            _SafeStr_7263.remove(param1);
         }
         return _loc2_;
      }
      
      private function checkPageIndex() : void
      {
         if(this._SafeStr_2781 >= this.getPageCount())
         {
            this._SafeStr_2781 = Math.max(0,this.getPageCount() - 1);
         }
      }
      
      public function getPageCount() : int
      {
         return Math.ceil(filteredFriends.length / 100);
      }
      
      public function getStartFriendIndex() : int
      {
         checkPageIndex();
         return this._SafeStr_2781 * 100;
      }
      
      public function getEndFriendIndex() : int
      {
         checkPageIndex();
         return Math.min((this._SafeStr_2781 + 1) * 100,filteredFriends.length);
      }
      
      public function setOpen(param1:Boolean) : void
      {
         _open = param1;
         if(!param1)
         {
            for each(var _loc2_ in _SafeStr_3559.getValues())
            {
               _loc2_.selected = false;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get received() : Boolean
      {
         return _SafeStr_9863;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get friends() : Array
      {
         return _SafeStr_3559.getValues();
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function get open() : Boolean
      {
         return _open;
      }
      
      public function get pageIndex() : int
      {
         return _SafeStr_2781;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         _SafeStr_6543 = param1;
      }
      
      public function set received(param1:Boolean) : void
      {
         _SafeStr_9863 = param1;
      }
      
      public function set pageIndex(param1:int) : void
      {
         _SafeStr_2781 = param1;
      }
      
      public function get filter() : String
      {
         return _SafeStr_3352;
      }
      
      public function set filter(param1:String) : void
      {
         if(param1 != _SafeStr_3352)
         {
            _SafeStr_3352 = param1;
            updateFilteredFriends();
         }
      }
      
      private function acceptFilter(param1:Friend) : Boolean
      {
         return _SafeStr_3352.length == 0 || param1.name.toLowerCase().indexOf(_SafeStr_3352) != -1;
      }
      
      private function updateFilteredFriends() : void
      {
         if(_SafeStr_3559 == null)
         {
            return;
         }
         if(_SafeStr_3352.length == 0)
         {
            _SafeStr_7263 = null;
            return;
         }
         _SafeStr_7263 = new _SafeCls_58();
         for each(var _loc1_ in _SafeStr_3559.getValues())
         {
            if(acceptFilter(_loc1_))
            {
               _SafeStr_7263.add(_loc1_.id,_loc1_);
            }
         }
      }
      
      public function get filteredFriends() : Array
      {
         return _SafeStr_7263 == null ? _SafeStr_3559.getValues() : _SafeStr_7263.getValues();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2781 = "_-aS"
 * @identifier _SafeStr_3352 = "_-81C"
 * @identifier _SafeStr_3559 = "_-sa"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7263 = "_-ua"
 * @identifier _SafeStr_9863 = "_-418"
 */
