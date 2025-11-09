package com.sulake.habbo.session.handler
{
   import _SafePkg_664._SafeCls_663;
   import _SafePkg_664._SafeCls_1003;
   import _SafePkg_664._SafeCls_883;
   import _SafePkg_1472._SafeCls_1531;
   import _SafePkg_1472._SafeCls_1471;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomPermissionsHandler extends BaseHandler
   {
      
      public function RoomPermissionsHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_1003(onYouAreController));
         param1.addMessageEvent(new _SafeCls_883(onYouAreNotController));
         param1.addMessageEvent(new _SafeCls_663(onYouAreOwner));
      }
      
      private function onYouAreController(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_1003 = param1 as _SafeCls_1003;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1531 = _loc4_.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.roomControllerLevel = _loc2_.roomControllerLevel;
      }
      
      private function onYouAreNotController(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_883 = param1 as _SafeCls_883;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1471 = _loc4_.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.roomControllerLevel = 0;
      }
      
      private function onYouAreOwner(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_663 = param1 as _SafeCls_663;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.isRoomOwner = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_663 = "_-4Z"
 * @identifier _SafeCls_883 = "_-k5"
 * @identifier _SafeCls_1003 = "_-N2J"
 * @identifier _SafeCls_1471 = "_-n1T"
 * @identifier _SafeCls_1531 = "_-229"
 * @identifier _SafePkg_664 = "_-T1b"
 * @identifier _SafePkg_1472 = "_-Y14"
 * @identifier _SafeStr_6576 = "_-rQ"
 */
