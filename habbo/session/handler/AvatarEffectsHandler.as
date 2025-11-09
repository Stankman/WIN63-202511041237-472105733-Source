package com.sulake.habbo.session.handler
{
   import _SafePkg_1359._SafeCls_1709;
   import _SafePkg_336._SafeCls_1287;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   
   public class AvatarEffectsHandler extends BaseHandler
   {
      
      public function AvatarEffectsHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
      }
      
      private function onAvatarEffects(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1287 = param1 as _SafeCls_1287;
         var _loc2_:_SafeCls_1709 = _loc3_.getParser() as _SafeCls_1709;
         _SafeCls_48.log("Received active avatar effects: " + _loc2_.effects);
         if(listener && listener.events)
         {
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_1287 = "_-3v"
 * @identifier _SafeCls_1709 = "_-L1Q"
 * @identifier _SafePkg_336 = "_-EM"
 * @identifier _SafePkg_1359 = "_-31l"
 */
