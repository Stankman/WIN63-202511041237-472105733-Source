package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.view.tabs.ITab;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_6047 extends IUnknown
   {
      
      function get events() : IEventDispatcher;
      
      function set visible(param1:Boolean) : void;
      
      function get visible() : Boolean;
      
      function selectTab(param1:ITab, param2:Boolean) : void;
      
      function deSelect(param1:Boolean) : void;
      
      function getAvatarFaceBitmap(param1:String) : BitmapData;
      
      function getGroupIconBitmap(param1:String) : BitmapData;
      
      function setMessengerIconNotify(param1:Boolean) : void;
      
      function setFriendListIconNotify(param1:Boolean) : void;
      
      function removeMessengerNotifications() : void;
      
      function get friendBarWidth() : int;
      
      function getIconLocation(param1:String) : _SafeCls_5986;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6047 = "_-01F"
 */
