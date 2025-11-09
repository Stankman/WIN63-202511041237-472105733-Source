package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_220._SafeCls_2085;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   
   public class FriendRequest implements _SafeCls_47
   {
      
      public static const STATE_OPEN:int = 1;
      
      public static const STATE_ACCEPTED:int = 2;
      
      public static const STATE_DECLINED:int = 3;
      
      public static const STATE_FAILED:int = 4;
      
      private var _SafeStr_2805:int;
      
      private var _requesterName:String;
      
      private var _SafeStr_2986:int;
      
      private var _SafeStr_2288:int = 1;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      public function FriendRequest(param1:_SafeCls_2085)
      {
         super();
         _SafeStr_2805 = param1.requestId;
         _requesterName = param1.requesterName;
         _SafeStr_2986 = param1.requesterUserId;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(view != null)
         {
            view.destroy();
            view = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_2805;
      }
      
      public function get requesterName() : String
      {
         return _requesterName;
      }
      
      public function get requesterUserId() : int
      {
         return _SafeStr_2986;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         _SafeStr_6543 = param1;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_2288 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2085 = "_-P1i"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2805 = "_-Q1v"
 * @identifier _SafeStr_2986 = "_-I1m"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
