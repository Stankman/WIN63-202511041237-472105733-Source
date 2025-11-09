package com.sulake.habbo.ui.widget.doorbell
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDoorbellEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetLetUserInMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class DoorbellWidget extends RoomWidgetBase
   {
      
      private static const MAX_USERS_ON_DOORBELL_LIST:int = 50;
      
      private var _users:Array;
      
      private var _SafeStr_6543:DoorbellView;
      
      public function DoorbellWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
         _SafeStr_6543 = new DoorbellView(this);
         _users = [];
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _SafeStr_6543.mainWindow;
      }
      
      public function get users() : Array
      {
         return _users;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _users = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWDE_RINGING",onDoorbellRinging);
         param1.addEventListener("RWDE_REJECTED",onDoorbellHandled);
         param1.addEventListener("RWDE_ACCEPTED",onDoorbellHandled);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWDE_RINGING",onDoorbellRinging);
         param1.removeEventListener("RWDE_REJECTED",onDoorbellHandled);
         param1.removeEventListener("RWDE_ACCEPTED",onDoorbellHandled);
      }
      
      private function onDoorbellRinging(param1:RoomWidgetDoorbellEvent) : void
      {
         addUser(param1.userName);
      }
      
      private function onDoorbellHandled(param1:RoomWidgetDoorbellEvent) : void
      {
         removeUser(param1.userName);
      }
      
      public function addUser(param1:String) : void
      {
         if(_users.indexOf(param1) != -1)
         {
            return;
         }
         if(_users.length >= 50)
         {
            deny(param1);
            return;
         }
         _users.push(param1);
         _SafeStr_6543.update();
      }
      
      public function removeUser(param1:String) : void
      {
         var _loc2_:int = int(_users.indexOf(param1));
         if(_loc2_ == -1)
         {
            return;
         }
         _users.splice(_loc2_,1);
         _SafeStr_6543.update();
      }
      
      public function accept(param1:String) : void
      {
         var _loc2_:RoomWidgetLetUserInMessage = new RoomWidgetLetUserInMessage(param1,true);
         messageListener.processWidgetMessage(_loc2_);
         removeUser(param1);
      }
      
      public function deny(param1:String) : void
      {
         var _loc2_:RoomWidgetLetUserInMessage = new RoomWidgetLetUserInMessage(param1,false);
         messageListener.processWidgetMessage(_loc2_);
         removeUser(param1);
      }
      
      public function denyAll() : void
      {
         while(_users.length > 0)
         {
            deny(_users[0]);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
