package com.sulake.habbo.ui
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public interface IRoomWidgetHandler extends _SafeCls_47
   {
      
      function get type() : String;
      
      function set container(param1:IRoomWidgetHandlerContainer) : void;
      
      function getWidgetMessages() : Array;
      
      function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent;
      
      function getProcessedEvents() : Array;
      
      function processEvent(param1:Event) : void;
      
      function update() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
