package com.sulake.habbo.session.handler
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.session.IRoomHandlerListener;
   
   public class BaseHandler implements _SafeCls_47
   {
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_2200:IRoomHandlerListener;
      
      private var _disposed:Boolean = false;
      
      public var _SafeStr_6576:int;
      
      public function BaseHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super();
         _SafeStr_2139 = param1;
         _SafeStr_2200 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_2139 = null;
         _SafeStr_2200 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_2139;
      }
      
      public function get listener() : IRoomHandlerListener
      {
         return _SafeStr_2200;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_6576 = "_-rQ"
 */
