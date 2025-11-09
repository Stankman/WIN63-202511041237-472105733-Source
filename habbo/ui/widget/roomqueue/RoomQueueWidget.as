package com.sulake.habbo.ui.widget.roomqueue
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomQueueUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomQueueMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class RoomQueueWidget extends RoomWidgetBase
   {
      
      private var _window:_SafeCls_6138;
      
      private var _config:_SafeCls_53;
      
      private var _SafeStr_7741:int;
      
      private var _SafeStr_9503:Boolean;
      
      private var _SafeStr_3599:String;
      
      private var _SafeStr_9278:Boolean;
      
      public function RoomQueueWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53)
      {
         super(param1,param2,param3,param4);
         _config = param5;
      }
      
      override public function dispose() : void
      {
         removeWindow();
         _config = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWRQUE_VISITOR_QUEUE_STATUS",onQueueStatus);
         param1.addEventListener("RWRQUE_SPECTATOR_QUEUE_STATUS",onQueueStatus);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWRQUE_VISITOR_QUEUE_STATUS",onQueueStatus);
         param1.removeEventListener("RWRQUE_SPECTATOR_QUEUE_STATUS",onQueueStatus);
      }
      
      private function removeWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onQueueStatus(param1:RoomWidgetRoomQueueUpdateEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.isActive)
         {
            _SafeStr_3599 = param1.type;
            _SafeStr_7741 = param1.position;
         }
         _SafeStr_9503 = param1.hasHabboClub;
         _SafeStr_9278 = param1.isClubQueue;
         localizations.registerParameter("room.queue.position","position",_SafeStr_7741.toString());
         localizations.registerParameter("room.queue.position.hc","position",_SafeStr_7741.toString());
         localizations.registerParameter("room.queue.spectator.position","position",_SafeStr_7741.toString());
         localizations.registerParameter("room.queue.spectator.position.hc","position",_SafeStr_7741.toString());
         showInterface();
      }
      
      private function createWindow() : Boolean
      {
         if(_window != null)
         {
            return true;
         }
         var _loc2_:XmlAsset = assets.getAssetByName("room_queue") as XmlAsset;
         _window = windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_6138;
         if(_window == null)
         {
            return false;
         }
         _window.visible = false;
         var _loc1_:_SafeCls_5959 = _window.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",exitQueue);
         }
         _loc1_ = _window.findChildByName("cancel_button");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",exitQueue);
         }
         _loc1_ = _window.findChildByName("link_text");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",openLink);
         }
         _loc1_ = _window.findChildByName("change_button");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",changeQueue);
         }
         return true;
      }
      
      private function showInterface() : void
      {
         if(!createWindow())
         {
            return;
         }
         var _loc2_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc2_ != null)
         {
            switch(_SafeStr_3599)
            {
               case "RWRQUE_VISITOR_QUEUE_STATUS":
                  _loc2_.caption = _SafeStr_9278 ? "${room.queue.position.hc}" : "${room.queue.position}";
                  break;
               case "RWRQUE_SPECTATOR_QUEUE_STATUS":
                  _loc2_.caption = _SafeStr_9278 ? "${room.queue.spectator.position.hc}" : "${room.queue.spectator.position}";
            }
         }
         var _loc1_:_SafeCls_5986 = _window.findChildByName("club_container") as _SafeCls_5986;
         if(_loc1_ != null)
         {
            _loc1_.visible = !_SafeStr_9503;
         }
         _window.visible = true;
      }
      
      private function exitQueue(param1:WindowMouseEvent) : void
      {
         if(messageListener == null)
         {
            return;
         }
         var _loc2_:RoomWidgetRoomQueueMessage = new RoomWidgetRoomQueueMessage("RWRQM_EXIT_QUEUE");
         messageListener.processWidgetMessage(_loc2_);
         removeWindow();
      }
      
      private function openLink(param1:WindowMouseEvent) : void
      {
         messageListener.processWidgetMessage(new RoomWidgetRoomQueueMessage("RWRQM_CLUB_LINK"));
      }
      
      private function changeQueue(param1:WindowMouseEvent) : void
      {
         var _loc2_:RoomWidgetRoomQueueMessage = null;
         if(messageListener == null)
         {
            return;
         }
         if(_SafeStr_3599 == "RWRQUE_VISITOR_QUEUE_STATUS")
         {
            _loc2_ = new RoomWidgetRoomQueueMessage("RWRQM_CHANGE_TO_SPECTATOR_QUEUE");
         }
         else
         {
            _loc2_ = new RoomWidgetRoomQueueMessage("RWRQM_CHANGE_TO_VISITOR_QUEUE");
         }
         messageListener.processWidgetMessage(_loc2_);
         removeWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_3599 = "_-6Y"
 * @identifier _SafeStr_7741 = "_-LU"
 * @identifier _SafeStr_9278 = "_-XQ"
 * @identifier _SafeStr_9503 = "_-h1J"
 */
