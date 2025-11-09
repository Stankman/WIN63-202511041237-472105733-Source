package com.sulake.core.communication.messages
{
   import com.sulake.core.communication.connection.IConnection;
   
   public class MessageEvent implements IMessageEvent
   {
      
      protected var _callback:Function;
      
      protected var _SafeStr_2139:IConnection;
      
      private var _SafeStr_2620:Class;
      
      protected var _SafeStr_2127:IMessageParser;
      
      public function MessageEvent(param1:Function, param2:Class)
      {
         super();
         _callback = param1;
         _SafeStr_2620 = param2;
      }
      
      public function dispose() : void
      {
         _callback = null;
         _SafeStr_2620 = null;
         _SafeStr_2139 = null;
         _SafeStr_2127 = null;
      }
      
      public function get callback() : Function
      {
         return _callback;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_2139 = param1;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_2139;
      }
      
      public function get parserClass() : Class
      {
         return _SafeStr_2620;
      }
      
      public function get parser() : IMessageParser
      {
         return _SafeStr_2127;
      }
      
      public function set parser(param1:IMessageParser) : void
      {
         _SafeStr_2127 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2127 = "_-G1C"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2620 = "_-m1h"
 */
