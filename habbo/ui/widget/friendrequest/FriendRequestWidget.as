package com.sulake.habbo.ui.widget.friendrequest
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFriendRequestUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserLocationUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFriendRequestMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetObjectLocationMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenProfileMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class FriendRequestWidget extends RoomWidgetBase implements _SafeCls_75
   {
      
      private var _SafeStr_6578:_SafeCls_54;
      
      private var _SafeStr_2233:_SafeCls_58;
      
      public function FriendRequestWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_54)
      {
         super(param1,param2,param3,param4);
         _SafeStr_6578 = param5;
         _SafeStr_2233 = new _SafeCls_58();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6578)
         {
            _SafeStr_6578.removeUpdateReceiver(this);
            _SafeStr_6578 = null;
         }
         if(_SafeStr_2233)
         {
            for each(var _loc1_ in _SafeStr_2233)
            {
               _loc1_.dispose();
               _loc1_ = null;
            }
            _SafeStr_2233.dispose();
            _SafeStr_2233 = null;
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(!param1)
         {
            return;
         }
         param1.addEventListener("RWFRUE_SHOW_FRIEND_REQUEST",eventHandler);
         param1.addEventListener("RWFRUE_HIDE_FRIEND_REQUEST",eventHandler);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWFRUE_SHOW_FRIEND_REQUEST",eventHandler);
         param1.removeEventListener("RWFRUE_HIDE_FRIEND_REQUEST",eventHandler);
      }
      
      private function eventHandler(param1:RoomWidgetFriendRequestUpdateEvent) : void
      {
         if(!param1)
         {
            return;
         }
         switch(param1.type)
         {
            case "RWFRUE_SHOW_FRIEND_REQUEST":
               addRequest(param1.requestId,new FriendRequestDialog(this,param1.requestId,param1.userId,param1.userName));
               break;
            case "RWFRUE_HIDE_FRIEND_REQUEST":
               removeRequest(param1.requestId);
         }
         checkUpdateNeed();
      }
      
      public function checkUpdateNeed() : void
      {
         if(!_SafeStr_6578)
         {
            return;
         }
         if(_SafeStr_2233 && _SafeStr_2233.length > 0)
         {
            _SafeStr_6578.registerUpdateReceiver(this,10);
         }
         else
         {
            _SafeStr_6578.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         if(!_SafeStr_2233)
         {
            return;
         }
         for each(var _loc2_ in _SafeStr_2233)
         {
            if(_loc2_)
            {
               var _loc3_:RoomWidgetUserLocationUpdateEvent = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc2_.userId,1)) as RoomWidgetUserLocationUpdateEvent;
            }
         }
      }
      
      public function acceptRequest(param1:int) : void
      {
         if(!messageListener)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetFriendRequestMessage("RWFRM_ACCEPT",param1));
         removeRequest(param1);
      }
      
      public function declineRequest(param1:int) : void
      {
         if(!messageListener)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetFriendRequestMessage("RWFRM_DECLINE",param1));
         removeRequest(param1);
      }
      
      public function ignoreRequest(param1:int) : void
      {
         removeRequest(param1);
      }
      
      private function addRequest(param1:int, param2:FriendRequestDialog) : void
      {
         if(!_SafeStr_2233 || !param2)
         {
            return;
         }
         _SafeStr_2233.add(param1,param2);
      }
      
      private function removeRequest(param1:int) : void
      {
         if(!_SafeStr_2233)
         {
            return;
         }
         var _loc2_:FriendRequestDialog = _SafeStr_2233.getValue(param1) as FriendRequestDialog;
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_2233.remove(param1);
         _loc2_.dispose();
         checkUpdateNeed();
      }
      
      public function showProfile(param1:int, param2:String) : void
      {
         messageListener.processWidgetMessage(new RoomWidgetOpenProfileMessage("RWOPEM_OPEN_USER_PROFILE",param1,param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeStr_2233 = "_-rS"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
