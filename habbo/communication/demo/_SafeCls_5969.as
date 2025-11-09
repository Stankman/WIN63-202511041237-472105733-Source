package com.sulake.habbo.communication.demo
{
   import _SafePkg_272._SafeCls_1299;
   import _SafePkg_272._SafeCls_1306;
   import _SafePkg_332._SafeCls_331;
   import _SafePkg_1364._SafeCls_1660;
   import _SafePkg_184._SafeCls_821;
   import _SafePkg_164._SafeCls_647;
   import _SafePkg_164._SafeCls_180;
   import _SafePkg_164._SafeCls_321;
   import _SafePkg_164._SafeCls_1274;
   import _SafePkg_164._SafeCls_644;
   import _SafePkg_164._SafeCls_369;
   import _SafePkg_164._SafeCls_397;
   import _SafePkg_164._SafeCls_1321;
   import _SafePkg_79._SafeCls_796;
   import _SafePkg_79._SafeCls_507;
   import _SafePkg_79._SafeCls_1035;
   import _SafePkg_79._SafeCls_528;
   import _SafePkg_79._SafeCls_665;
   import _SafePkg_1487._SafeCls_1840;
   import _SafePkg_1487._SafeCls_1486;
   import _SafePkg_1624._SafeCls_1623;
   import _SafePkg_296._SafeCls_1158;
   import com.hurlant.crypto.rsa.RSAKey;
   import com.hurlant.math.BigInteger;
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.encryption.CryptoTools;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.handshake._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969
   {
      
      private var _SafeStr_6578:_SafeCls_4706;
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_7462:_SafeCls_76;
      
      private var _privateKey:String;
      
      private var _handshakeInProgress:Boolean;
      
      private var _logoutInProgress:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent> = new Vector.<IMessageEvent>(0);
      
      private var _rsa:RSAKey;
      
      public function _SafeCls_5969(param1:_SafeCls_4706, param2:_SafeCls_59)
      {
         super();
         _SafeStr_6578 = param1;
         _communication = param2;
         var _loc3_:IConnection = _communication.connection;
         if(_loc3_ == null)
         {
            throw new Error("Connection is required to initialize!");
         }
         _loc3_.addEventListener("connect",onConnectionEstablished);
         _loc3_.addEventListener("close",onConnectionDisconnected);
         addHabboConnectionMessageEvent(new _SafeCls_1306(onMaintenance));
         addHabboConnectionMessageEvent(new _SafeCls_397(onDisconnectReason));
         addHabboConnectionMessageEvent(new _SafeCls_321(onUniqueMachineId));
         addHabboConnectionMessageEvent(new _SafeCls_331(onErrorReport));
         addHabboConnectionMessageEvent(new _SafeCls_1274(onCompleteDiffieHandshake));
         addHabboConnectionMessageEvent(new _SafeCls_644(onAuthenticationOK));
         addHabboConnectionMessageEvent(new _SafeCls_1321(onIdentityAccounts));
         addHabboConnectionMessageEvent(new _SafeCls_180(onInitDiffieHandshake));
         addHabboConnectionMessageEvent(new _SafeCls_647(onGenericError));
         addHabboConnectionMessageEvent(new _SafeCls_1299(onLoginFailedHotelClosed));
         addHabboConnectionMessageEvent(new _SafeCls_369(onPing));
         _SafeStr_6578.context.events.addEventListener("unload",unloading);
      }
      
      private static function setReasonProperty(param1:String, param2:String) : String
      {
         if(param1.indexOf("%reason%") != -1)
         {
            return param1.replace("%reason%",param2);
         }
         return param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:IConnection = null;
         if(_communication)
         {
            _loc1_ = _communication.connection;
            if(_loc1_ != null)
            {
               _loc1_.removeEventListener("connect",onConnectionEstablished);
               _loc1_.removeEventListener("close",onConnectionDisconnected);
            }
            for each(var _loc2_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc2_);
            }
            _messageEvents = new Vector.<IMessageEvent>(0);
         }
         _SafeStr_6578 = null;
         _communication = null;
         _SafeStr_7462 = null;
      }
      
      private function addHabboConnectionMessageEvent(param1:IMessageEvent) : void
      {
         _communication.addHabboConnectionMessageEvent(param1);
         _messageEvents.push(param1);
      }
      
      private function unloading(param1:Event) : void
      {
         _logoutInProgress = true;
      }
      
      private function onInitDiffieHandshake(param1:IMessageEvent) : void
      {
         var _loc16_:IConnection = param1.connection;
         var _loc2_:_SafeCls_180 = param1 as _SafeCls_180;
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:ByteArray = new ByteArray();
         _loc3_.writeBytes(CryptoTools.hexStringToByteArray(_loc2_.encryptedPrime));
         _loc4_.writeBytes(CryptoTools.hexStringToByteArray(_loc2_.encryptedGenerator));
         var _loc5_:ByteArray = new ByteArray();
         var _loc8_:ByteArray = new ByteArray();
         _rsa = RSAKey.parsePublicKey(_SafeCls_19._SafeStr_40(-1820302793),"10001");
         _rsa.verify(_loc3_,_loc5_,_loc3_.length);
         _rsa.verify(_loc4_,_loc8_,_loc4_.length);
         var _loc11_:BigInteger = new BigInteger(_loc5_.toString(),10);
         var _loc12_:BigInteger = new BigInteger(_loc8_.toString(),10);
         var _loc10_:BigInteger = BigInteger.nbv(2);
         if(_loc11_.compareTo(_loc10_) <= 0 || _loc12_.compareTo(_loc11_) >= 0)
         {
            _SafeCls_114.crash("Invalid DH prime and generator",29);
            return;
         }
         if(_loc11_.equals(_loc12_))
         {
            _SafeCls_114.crash("Invalid DH prime and generator",29);
            return;
         }
         _SafeStr_7462 = _communication.initializeKeyExchange(_loc11_,_loc12_);
         var _loc6_:* = null;
         var _loc13_:int = 10;
         var _loc7_:String = null;
         while(_loc13_ > 0)
         {
            _loc7_ = generateRandomHexString(30);
            _SafeStr_7462.init(_loc7_);
            var _loc9_:String = _SafeStr_7462.getPublicKey(10);
            if(_loc9_.length >= 64)
            {
               _loc6_ = null;
               _privateKey = _loc7_;
               break;
            }
            if(_loc6_ == null || null.length > _loc6_.length)
            {
               _loc6_ = null;
               _privateKey = _loc7_;
            }
            _loc13_--;
         }
         if(_loc7_ != _privateKey)
         {
            _SafeStr_7462.init(_privateKey);
         }
         var _loc15_:ByteArray = new ByteArray();
         var _loc14_:ByteArray = new ByteArray();
         _loc15_.writeMultiByte(_loc6_,"iso-8859-1");
         _rsa.encrypt(_loc15_,_loc14_,_loc15_.length);
         _loc16_.sendUnencrypted(new _SafeCls_528(CryptoTools.byteArrayToHexString(_loc14_)));
      }
      
      private function onCompleteDiffieHandshake(param1:IMessageEvent) : void
      {
         var _loc9_:IEncryption = null;
         var _loc7_:IConnection = param1.connection;
         var _loc4_:_SafeCls_1274 = param1 as _SafeCls_1274;
         var _loc6_:ByteArray = new ByteArray();
         var _loc3_:ByteArray = new ByteArray();
         _loc6_.writeBytes(CryptoTools.hexStringToByteArray(_loc4_.encryptedPublicKey));
         _rsa.verify(_loc6_,_loc3_,_loc6_.length);
         _rsa.dispose();
         _SafeStr_7462.generateSharedKey(_loc3_.toString(),10);
         var _loc2_:String = _SafeStr_7462.getSharedKey(16).toUpperCase();
         if(!_SafeStr_7462.isValidServerPublicKey())
         {
            return;
         }
         var _loc8_:ByteArray = CryptoTools.hexStringToByteArray(_loc2_);
         _loc8_.position = 0;
         var _loc5_:IEncryption = _communication.initializeEncryption();
         _loc5_.init(_loc8_);
         if(_loc4_.serverClientEncryption)
         {
            _loc9_ = _communication.initializeEncryption();
            _loc9_.init(_loc8_);
         }
         _loc7_.setEncryption(_loc5_,_loc9_);
         _handshakeInProgress = false;
         _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKED");
         _SafeStr_6578.sendConnectionParameters(_loc7_);
      }
      
      private function onAuthenticationOK(param1:_SafeCls_644) : void
      {
         var _loc4_:IConnection = param1.connection;
         _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_AUTHENTICATED");
         var _loc2_:_SafeCls_1035 = new _SafeCls_1035();
         _loc4_.send(_loc2_);
         var _loc3_:_SafeCls_1158 = new _SafeCls_1158("Login","socket","client.auth_ok");
         _loc4_.send(_loc3_);
         var _loc5_:_SafeCls_821 = new _SafeCls_821();
         _loc4_.send(_loc5_);
         _communication.suggestedLoginActions = param1.suggestedLoginActions;
         _SafeStr_6578.loginOk();
      }
      
      private function onLoginFailedHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1840 = (param1 as _SafeCls_1299).getParser();
         _SafeStr_6578.handleLoginFailedHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute);
      }
      
      private function onGenericError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1660 = (param1 as _SafeCls_647).getParser();
         switch(_loc2_.errorCode)
         {
            case -3:
               _SafeStr_6578.alert("${connection.error.id.title}","${connection.login.error.-3.desc}");
               break;
            case -400:
               _SafeStr_6578.alert("${connection.error.id.title}","${connection.login.error.-400.desc}");
         }
      }
      
      private function onPing(param1:IMessageEvent) : void
      {
         var _loc2_:IConnection = param1.connection;
         var _loc3_:_SafeCls_507 = new _SafeCls_507();
         _loc2_.send(_loc3_);
      }
      
      [SecureSWF(controlFlow="0",codeWrap="off")]
      private function onUniqueMachineId(param1:_SafeCls_321) : void
      {
         CommunicationUtils.writeSOLProperty("machineid",param1.machineID);
      }
      
      private function onIdentityAccounts(param1:_SafeCls_1321) : void
      {
         var _loc3_:String = null;
         var _loc6_:AvatarData = null;
         var _loc4_:Vector.<AvatarData> = new Vector.<AvatarData>(0);
         var _loc2_:Dictionary = param1.getParser().accounts;
         for(var _loc5_ in _loc2_)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc6_ = new AvatarData(null);
            _loc6_.id = parseInt(_loc5_);
            _loc6_.name = _loc3_;
            _loc4_.push(_loc6_);
         }
         _SafeStr_6578.onUserList(_loc4_);
      }
      
      private function onErrorReport(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1623 = (param1 as _SafeCls_331).getParser();
         var _loc3_:int = _loc2_.errorCode;
         var _loc4_:int = _loc2_.messageId;
         _SafeStr_6578.handleErrorMessage(_loc3_,_loc4_);
      }
      
      private function onConnectionEstablished(param1:Event = null) : void
      {
         var _loc2_:IConnection = _communication.connection;
         if(_loc2_ != null)
         {
            _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_ESTABLISHED");
            _logoutInProgress = false;
            _handshakeInProgress = true;
            _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKING");
            _loc2_.sendUnencrypted(new _SafeCls_665());
            _loc2_.sendUnencrypted(new _SafeCls_796());
         }
      }
      
      private function onMaintenance(param1:_SafeCls_1306) : void
      {
         var _loc2_:_SafeCls_1486 = param1.parser as _SafeCls_1486;
         _SafeCls_48.log("Got maintenance status, with minutes left: " + _loc2_.minutesUntilMaintenance.toString());
         _SafeStr_6578.localization.registerParameter("disconnected.maintenance_status","%minutes%",_loc2_.minutesUntilMaintenance.toString());
         var _loc3_:String = _SafeStr_6578.localization.getLocalization("disconnected.maintenance_status");
         _SafeStr_6578.disconnected(-2,_loc3_);
      }
      
      private function onDisconnectReason(param1:_SafeCls_397) : void
      {
         if(_handshakeInProgress)
         {
            _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
         }
         _SafeCls_48.log("[HabboLogin] Got disconnect reason: " + param1.reason);
         _SafeStr_6578.disconnected(param1.reason,param1.getReasonName());
         _handshakeInProgress = false;
         _logoutInProgress = true;
      }
      
      private function handleWebLogout(param1:_SafeCls_397) : void
      {
         var _loc2_:String = _SafeStr_6578.getProperty("logout.url");
         if(_loc2_.length > 0)
         {
            _loc2_ = setReasonProperty(_loc2_,param1.reasonString);
            _loc2_ = setOriginProperty(_loc2_);
            _loc2_ += "&id=" + param1.reason;
            if(_SafeStr_6578.context.configuration.getInteger("spaweb",0) == 1)
            {
               HabboWebTools.sendDisconnectToWeb(param1.reason,param1.reasonString);
            }
            else
            {
               HabboWebTools.openWebPage(_loc2_,"_self");
            }
         }
      }
      
      private function setOriginProperty(param1:String) : String
      {
         if(param1.indexOf("%origin%") != -1)
         {
            return param1.replace("%origin%",_SafeStr_6578.getProperty("flash.client.origin"));
         }
         return param1;
      }
      
      private function onConnectionDisconnected(param1:Event) : void
      {
         var _loc2_:String = null;
         if(_SafeStr_6578.isRoomViewerMode)
         {
            return;
         }
         if(_handshakeInProgress)
         {
            _SafeStr_6578.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
         }
         if(ExternalInterface.available)
         {
            ExternalInterface.call("FlashExternalInterface.logDisconnection","Communication failure, client disconnected.");
            if(param1.type == "close" && !_logoutInProgress)
            {
               _loc2_ = _SafeStr_6578.getProperty("logout.disconnect.url");
               _loc2_ = setOriginProperty(_loc2_);
               if(_SafeStr_6578.context.configuration.getInteger("spaweb",0) == 1)
               {
                  HabboWebTools.sendDisconnectToWeb(-1,"HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
               }
               else
               {
                  HabboWebTools.openWebPage(_loc2_,"_self");
               }
            }
         }
         if(param1.type == "close" && !_logoutInProgress)
         {
            _SafeStr_6578.disconnected(-3,"");
         }
      }
      
      private function generateRandomHexString(param1:uint = 16) : String
      {
         var _loc5_:int = 0;
         var _loc4_:* = 0;
         var _loc3_:String = null;
         var _loc2_:String = "";
         _loc5_ = 0;
         while(_loc5_ < param1)
         {
            _loc4_ = Math.random() * 255;
            _loc3_ = _loc4_.toString(16);
            if(_loc3_.length < 2)
            {
               _loc3_ = "0" + _loc3_;
            }
            _loc2_ += _loc3_;
            _loc5_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_19 = "_a_-_---"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_76 = "_-q1Y"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_180 = "_-7Z"
 * @identifier _SafeCls_321 = "_-I23"
 * @identifier _SafeCls_331 = "_-Fs"
 * @identifier _SafeCls_369 = "_-Xx"
 * @identifier _SafeCls_397 = "_-v19"
 * @identifier _SafeCls_507 = "_-Mu"
 * @identifier _SafeCls_528 = "_-d1a"
 * @identifier _SafeCls_644 = "_-Wk"
 * @identifier _SafeCls_647 = "_-11r"
 * @identifier _SafeCls_665 = "_-t1F"
 * @identifier _SafeCls_796 = "_-B2n"
 * @identifier _SafeCls_821 = "_-nx"
 * @identifier _SafeCls_1035 = "_-Xw"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1274 = "_-V1P"
 * @identifier _SafeCls_1299 = "_-On"
 * @identifier _SafeCls_1306 = "_-sU"
 * @identifier _SafeCls_1321 = "_-y1L"
 * @identifier _SafeCls_1486 = "_-Ck"
 * @identifier _SafeCls_1623 = "_-l1W"
 * @identifier _SafeCls_1660 = "_-C2Z"
 * @identifier _SafeCls_1840 = "_-A2p"
 * @identifier _SafeCls_4706 = "_-42T"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafePkg_79 = "_-a1T"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_272 = "_-41t"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_332 = "_-H1w"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1487 = "_-c1H"
 * @identifier _SafePkg_1624 = "_-qG"
 * @identifier _SafeStr_40 = "_a_--_--"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_7462 = "_-x4"
 */
