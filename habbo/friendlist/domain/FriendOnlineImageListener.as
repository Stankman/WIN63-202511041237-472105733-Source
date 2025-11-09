package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   
   public class FriendOnlineImageListener implements _SafeCls_4502
   {
      
      private var _SafeStr_6643:Friend;
      
      private var _SafeStr_8254:FriendCategories;
      
      private var _disposed:Boolean;
      
      public function FriendOnlineImageListener(param1:Friend, param2:FriendCategories)
      {
         super();
         _SafeStr_6643 = param1;
         _SafeStr_8254 = param2;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_5991 = null;
         if(_SafeStr_8254 != null)
         {
            _loc2_ = _SafeStr_8254.deps.avatarManager.createAvatarImage(_SafeStr_6643.figure,"h",null,null);
            if(_loc2_ && !_loc2_.isPlaceholder())
            {
               _SafeStr_8254.notifyFriendOnline(_SafeStr_6643,_loc2_);
            }
            else if(_loc2_ != null)
            {
               _loc2_.dispose();
            }
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6643 = null;
         _SafeStr_8254 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeStr_6643 = "_-bp"
 * @identifier _SafeStr_8254 = "_-6p"
 */
