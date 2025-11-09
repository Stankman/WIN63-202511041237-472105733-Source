package com.sulake.habbo.friendbar.data
{
   import com.sulake.core.runtime.IUnknown;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_5987 extends IUnknown
   {
      
      function get events() : IEventDispatcher;
      
      function get numFriends() : int;
      
      function getFriendAt(param1:int) : _SafeCls_6274;
      
      function getFriendByID(param1:int) : _SafeCls_6274;
      
      function getFriendByName(param1:String) : _SafeCls_6274;
      
      function get numFriendRequests() : int;
      
      function getFriendRequestAt(param1:int) : _SafeCls_6263;
      
      function getFriendRequestByID(param1:int) : _SafeCls_6263;
      
      function getFriendRequestByName(param1:String) : _SafeCls_6263;
      
      function getFriendRequestList() : Array;
      
      function acceptFriendRequest(param1:int) : void;
      
      function acceptAllFriendRequests() : void;
      
      function declineFriendRequest(param1:int) : void;
      
      function declineAllFriendRequests() : void;
      
      function followToRoom(param1:int) : void;
      
      function startConversation(param1:int) : void;
      
      function findNewFriends() : void;
      
      function openUserTextSearch() : void;
      
      function sendGameTabTracking(param1:String) : void;
      
      function sendGameButtonTracking(param1:String) : void;
      
      function toggleFriendList() : void;
      
      function toggleMessenger() : void;
      
      function showProfile(param1:int) : void;
      
      function showProfileByName(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5987 = "_-y1Q"
 * @identifier _SafeCls_6263 = "_-Tb"
 * @identifier _SafeCls_6274 = "_-ez"
 */
