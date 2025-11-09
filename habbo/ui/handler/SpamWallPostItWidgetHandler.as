package com.sulake.habbo.ui.handler
{
   import _SafePkg_226._SafeCls_889;
   import _SafePkg_1372._SafeCls_1561;
   import _SafePkg_211._SafeCls_697;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSpamWallPostItEditEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetSpamWallPostItFinishEditingMessage;
   import flash.events.Event;
   
   public class SpamWallPostItWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_2139:IConnection = null;
      
      private var _SafeStr_9152:IMessageEvent;
      
      public function SpamWallPostItWidgetHandler()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : String
      {
         return "RWE_SPAMWALL_POSTIT_WIDGET";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_9152 = new _SafeCls_889(onSpamWallPostItRequest);
         _SafeStr_2139 = param1;
         _SafeStr_2139.addMessageEvent(_SafeStr_9152);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _SafeStr_2139.removeMessageEvent(_SafeStr_9152);
            _SafeStr_2139 = null;
         }
      }
      
      private function onSpamWallPostItRequest(param1:_SafeCls_889) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_1561 = param1.getParser();
         var _loc2_:int = _loc5_.itemId;
         var _loc6_:String = _loc5_.location;
         if(_container.inventory != null)
         {
            var _loc4_:_SafeCls_6011 = _container.inventory.getWallItemById(_loc2_);
         }
         if(_container != null)
         {
            if(_container.events != null)
            {
               _container.events.dispatchEvent(new RoomWidgetSpamWallPostItEditEvent("RWSWPUE_OPEN_EDITOR",_loc2_,_loc6_,"post_it"));
            }
         }
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWSWPUE_OPEN_EDITOR","RWSWPFEE_SEND_POSTIT_DATA"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc2_:RoomWidgetSpamWallPostItFinishEditingMessage = null;
         var _loc4_:* = param1.type;
         if("RWSWPFEE_SEND_POSTIT_DATA" === _loc4_)
         {
            _loc2_ = param1 as RoomWidgetSpamWallPostItFinishEditingMessage;
            if(_loc2_ != null)
            {
               if(_SafeStr_2139 != null)
               {
                  var _loc3_:_SafeCls_697 = new _SafeCls_697(_loc2_.objectId,_loc2_.location,_loc2_.colorHex,_loc2_.text);
                  _SafeStr_2139.send(null);
               }
            }
         }
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_697 = "_-e1F"
 * @identifier _SafeCls_889 = "_-ZY"
 * @identifier _SafeCls_1561 = "_-VO"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_9152 = "_-u1B"
 */
