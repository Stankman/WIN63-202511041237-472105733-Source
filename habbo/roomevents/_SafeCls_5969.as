package com.sulake.habbo.roomevents
{
   import _SafePkg_162._SafeCls_766;
   import _SafePkg_1436._SafeCls_1563;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_199._SafeCls_281;
   import _SafePkg_172._SafeCls_816;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_457;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1052;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2078;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1252;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_931;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1244;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_975;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_755;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_499;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_661;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_642;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_1028;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1947;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1392;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1599;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1749;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1484;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1389;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1702;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1463;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1914;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969 implements _SafeCls_47
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function _SafeCls_5969(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>(0);
         var _loc2_:_SafeCls_59 = _roomEvents.communication;
         addMessageEvent(new _SafeCls_755(onAction));
         addMessageEvent(new _SafeCls_931(onAddon));
         addMessageEvent(new _SafeCls_457(onOpen));
         addMessageEvent(new _SafeCls_661(onSelector));
         addMessageEvent(new _SafeCls_766(onGuildMemberships));
         addMessageEvent(new _SafeCls_499(onTrigger));
         addMessageEvent(new _SafeCls_723(onUserObject));
         addMessageEvent(new _SafeCls_1052(onVariable));
         addMessageEvent(new _SafeCls_975(onValidationError));
         addMessageEvent(new _SafeCls_642(onRewardFailed));
         addMessageEvent(new _SafeCls_281(onObjectRemove));
         addMessageEvent(new _SafeCls_816(onRoomExit));
         addMessageEvent(new _SafeCls_1244(onCondition));
         addMessageEvent(new _SafeCls_1252(onSaveSuccess));
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_roomEvents.communication.addHabboConnectionMessageEvent(param1));
      }
      
      private function onOpen(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1392 = (param1 as _SafeCls_457).getParser();
         _roomEvents.send(new _SafeCls_1028(_loc2_.stuffId));
      }
      
      private function onTrigger(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1914 = (param1 as _SafeCls_499).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onAction(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1389 = (param1 as _SafeCls_755).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onCondition(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1599 = (param1 as _SafeCls_1244).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onAddon(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1463 = (param1 as _SafeCls_931).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onVariable(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1749 = (param1 as _SafeCls_1052).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onSelector(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1484 = (param1 as _SafeCls_661).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = (param1 as _SafeCls_723).getParser();
         _roomEvents.userName = _loc2_.name;
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _roomEvents.wiredCtrl.close();
      }
      
      private function onObjectRemove(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1563 = (param1 as _SafeCls_281).getParser();
         _SafeCls_48.log("Received object remove event: " + _loc2_.id + ", " + _loc2_.isExpired);
         _roomEvents.wiredCtrl.stuffRemoved(_loc2_.id);
      }
      
      private function onRewardFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1702 = _SafeCls_642(param1).getParser();
         if(_loc2_.reason == 6)
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.rewardsuccess.title"),_roomEvents.localization.getLocalization("wiredfurni.rewardsuccess.body"),0,null);
         }
         else if(_loc2_.reason == 7)
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.badgereceived.title"),_roomEvents.localization.getLocalization("wiredfurni.badgereceived.body"),0,null);
         }
         else
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.rewardfailed.title"),_roomEvents.localization.getLocalization("wiredfurni.rewardfailed.reason." + _loc2_.reason),0,null);
         }
      }
      
      private function onValidationError(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1947 = _SafeCls_975(param1).getParser();
         var _loc6_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc5_ in _loc3_.parameters)
         {
            _loc6_.add(_loc5_.key,_loc5_.value);
         }
         var _loc2_:String = _roomEvents.localization.getLocalizationWithParamMap(_loc3_.localizationKey,_loc3_.localizationKey,_loc6_);
         var _loc4_:String = _roomEvents.localization.getLocalization("wiredfurni.error.title","Update failed");
         _roomEvents.windowManager.alert(_loc4_,_loc2_,0,null);
         _roomEvents.wiredCtrl.onSaveFailure();
      }
      
      private function onSaveSuccess(param1:IMessageEvent) : void
      {
         _roomEvents.wiredCtrl.onSaveSuccess();
      }
      
      private function onGuildMemberships(param1:_SafeCls_766) : void
      {
         _roomEvents.wiredCtrl.onGuildMemberships(param1);
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_59 = _roomEvents.communication;
         if(_messageEvents != null && _loc2_ != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _loc2_.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         _roomEvents = null;
      }
      
      public function get disposed() : Boolean
      {
         return _roomEvents == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_281 = "_-u1W"
 * @identifier _SafeCls_457 = "_-1t"
 * @identifier _SafeCls_499 = "_-Oz"
 * @identifier _SafeCls_642 = "_-h6"
 * @identifier _SafeCls_661 = "_-TX"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_755 = "_-Mw"
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_931 = "_-92U"
 * @identifier _SafeCls_975 = "_-Hb"
 * @identifier _SafeCls_1028 = "_-P1n"
 * @identifier _SafeCls_1052 = "_-2d"
 * @identifier _SafeCls_1244 = "_-F2I"
 * @identifier _SafeCls_1252 = "_-7i"
 * @identifier _SafeCls_1389 = "_-t1Y"
 * @identifier _SafeCls_1392 = "_-62B"
 * @identifier _SafeCls_1463 = "_-wR"
 * @identifier _SafeCls_1484 = "_-pr"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1563 = "_-OF"
 * @identifier _SafeCls_1599 = "_-I2C"
 * @identifier _SafeCls_1702 = "_-w1A"
 * @identifier _SafeCls_1749 = "_-VD"
 * @identifier _SafeCls_1914 = "_-z6"
 * @identifier _SafeCls_1947 = "_-1e"
 * @identifier _SafeCls_2078 = "_-62f"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1436 = "_-D2E"
 */
