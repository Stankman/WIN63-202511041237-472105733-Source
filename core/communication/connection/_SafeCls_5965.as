package com.sulake.core.communication.connection
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.communication._SafeCls_82;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageConfiguration;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.communication.messages.IPreEncryptionMessage;
   import com.sulake.core.communication.messages._SafeCls_6260;
   import com.sulake.core.communication.wireformat._SafeCls_6197;
   import com.sulake.core.communication.wireformat._SafeCls_6196;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils.ClassUtils;
   import com.sulake.core.utils.ErrorReportStorage;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.Socket;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5965 extends EventDispatcherWrapper implements IConnection, _SafeCls_47
   {
      
      public static const DEFAULT_SOCKET_TIMEOUT:int = 10000;
      
      private var _SafeStr_6604:Socket;
      
      private var _SafeStr_6829:Timer;
      
      private var _SafeStr_7834:int;
      
      private var _SafeStr_6766:ByteArray;
      
      private var _SafeStr_8228:_SafeCls_6196;
      
      private var _SafeStr_7962:IEncryption;
      
      private var _SafeStr_8134:IEncryption;
      
      private var _SafeStr_7195:_SafeCls_6260;
      
      private var _communicationManager:_SafeCls_82;
      
      private var _SafeStr_6877:_SafeCls_60;
      
      private var _SafeStr_9308:Boolean;
      
      private var _configurationReady:Boolean;
      
      private var _SafeStr_7532:Vector.<IMessageComposer>;
      
      private var _SafeStr_7830:Vector.<IMessageDataWrapper>;
      
      private var _lastProcessedMessage:IMessageDataWrapper;
      
      public function _SafeCls_5965(param1:_SafeCls_82, param2:_SafeCls_60)
      {
         super();
         _communicationManager = param1;
         _SafeStr_7195 = new _SafeCls_6260();
         _SafeStr_8228 = new _SafeCls_6197();
         createSocket();
         _SafeStr_6829 = new Timer(10000,1);
         _SafeStr_6829.addEventListener("timer",onTimeOutTimer);
         _SafeStr_6877 = param2;
      }
      
      private static function getKeyValue(param1:Array, param2:int) : String
      {
         var _loc5_:String = "";
         for each(var _loc3_ in param1)
         {
            for each(var _loc4_ in _loc3_)
            {
               _loc5_ += String.fromCharCode(65290 - _loc4_ + param2--);
            }
         }
         return _loc5_;
      }
      
      public function addListener(param1:String, param2:Function) : void
      {
         addEventListener(param1,param2);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            disposeSocket();
            if(_SafeStr_6829)
            {
               _SafeStr_6829.stop();
               _SafeStr_6829.removeEventListener("timer",onTimeOutTimer);
            }
            _SafeStr_6829 = null;
            _SafeStr_6766 = null;
            _SafeStr_6877 = null;
            _SafeStr_7962 = null;
            _SafeStr_8134 = null;
            _SafeStr_8228 = null;
            if(_SafeStr_7195)
            {
               _SafeStr_7195.dispose();
            }
            _SafeStr_7195 = null;
            _communicationManager = null;
            _SafeStr_6877 = null;
            _lastProcessedMessage = null;
            super.dispose();
         }
      }
      
      public function createSocket() : void
      {
         disposeSocket();
         _SafeStr_6766 = new ByteArray();
         _SafeStr_8134 = null;
         _SafeStr_7962 = null;
         _SafeStr_6604 = new Socket();
         _SafeStr_6604.addEventListener("connect",onConnect);
         _SafeStr_6604.addEventListener("complete",onComplete);
         _SafeStr_6604.addEventListener("close",onClose);
         _SafeStr_6604.addEventListener("socketData",onRead);
         _SafeStr_6604.addEventListener("securityError",onSecurityError);
         _SafeStr_6604.addEventListener("ioError",onIOError);
      }
      
      private function disposeSocket() : void
      {
         if(_SafeStr_6604)
         {
            _SafeStr_6604.removeEventListener("connect",onConnect);
            _SafeStr_6604.removeEventListener("complete",onComplete);
            _SafeStr_6604.removeEventListener("close",onClose);
            _SafeStr_6604.removeEventListener("socketData",onRead);
            _SafeStr_6604.removeEventListener("securityError",onSecurityError);
            _SafeStr_6604.removeEventListener("ioError",onIOError);
            if(_SafeStr_6604.connected)
            {
               _SafeStr_6604.close();
            }
            _SafeStr_6604 = null;
         }
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true",slr="true")]
      public function init(param1:String, param2:uint = 0, param3:Boolean = true) : Boolean
      {
         if(_SafeStr_6877)
         {
            _SafeStr_6877.connectionInit(param1,param2);
         }
         _SafeStr_6829.start();
         _SafeStr_7834 = getTimer();
         _SafeStr_6604.connect(param1 + (param3 ? "?TCP_NODELAY" : ""),param2);
         return true;
      }
      
      public function set timeout(param1:int) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6829.delay = param1;
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_7195.registerMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_7195.unregisterMessageEvent(param1);
      }
      
      public function isAuthenticated() : void
      {
         _SafeStr_9308 = true;
      }
      
      public function isConfigured() : void
      {
         _configurationReady = true;
         if(_SafeStr_7830)
         {
            for each(var _loc4_ in _SafeStr_7830)
            {
               var _loc1_:int = int(_loc4_.getID());
               var _loc3_:Array = parseReceivedMessage(_loc4_);
            }
         }
         if(_SafeStr_7532)
         {
            for each(var _loc2_ in _SafeStr_7532)
            {
               send(_loc2_);
            }
            _SafeStr_7532 = null;
         }
         _SafeStr_7532 = new Vector.<IMessageComposer>(0);
         _SafeStr_7830 = new Vector.<IMessageDataWrapper>(0);
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true")]
      public function send(param1:IMessageComposer) : Boolean
      {
         if(disposed)
         {
            return false;
         }
         if(_SafeStr_9308 && !_configurationReady)
         {
            if(_SafeStr_7532 == null)
            {
               _SafeStr_7532 = new Vector.<IMessageComposer>(0);
            }
            _SafeStr_7532.push(param1);
            return false;
         }
         var _loc4_:int = _SafeStr_7195.getMessageIDForComposer(param1);
         if(_loc4_ < 0)
         {
            return false;
         }
         var _loc2_:Array = param1.getMessageArray();
         var _loc3_:ByteArray = _SafeStr_8228.encode(_loc4_,_loc2_);
         if(_SafeStr_6877)
         {
            _SafeStr_6877.messageSent(String(_loc4_));
         }
         if(_SafeStr_7962 == null)
         {
            return false;
         }
         if(_SafeStr_6604.connected)
         {
            _SafeStr_7962.encipher(_loc3_);
            _SafeStr_6604.writeBytes(_loc3_);
            _SafeStr_6604.flush();
            return true;
         }
         return false;
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true")]
      public function sendUnencrypted(param1:IMessageComposer) : Boolean
      {
         if(disposed)
         {
            return false;
         }
         var _loc4_:int = _SafeStr_7195.getMessageIDForComposer(param1);
         if(_loc4_ < 0)
         {
            return false;
         }
         var _loc2_:Array = param1.getMessageArray();
         var _loc3_:ByteArray = _SafeStr_8228.encode(_loc4_,_loc2_);
         var _loc6_:String = getQualifiedClassName(param1);
         var _loc5_:Class = getDefinitionByName(_loc6_) as Class;
         if(!ClassUtils.implementsInterface(_loc5_,IPreEncryptionMessage))
         {
            return false;
         }
         if(_SafeStr_6877)
         {
            _SafeStr_6877.messageSent(String(_loc4_));
         }
         if(_SafeStr_6604.connected)
         {
            _SafeStr_6604.writeBytes(_loc3_);
            _SafeStr_6604.flush();
            return true;
         }
         return false;
      }
      
      public function setEncryption(param1:IEncryption, param2:IEncryption) : void
      {
         _SafeStr_7962 = param1;
         _SafeStr_8134 = param2;
      }
      
      public function registerMessageClasses(param1:IMessageConfiguration) : void
      {
         _SafeStr_7195.registerMessages(param1);
      }
      
      private function processData() : void
      {
         var _loc1_:Array = null;
         _loc1_ = splitReceivedMessages();
         for each(_lastProcessedMessage in _loc1_)
         {
            var _loc2_:int = int(_lastProcessedMessage.getID());
            if(_SafeStr_6877)
            {
               _SafeStr_6877.messageReceived(String(0));
            }
            if(_SafeStr_9308 && !_configurationReady)
            {
               if(_SafeStr_7830 == null)
               {
                  _SafeStr_7830 = new Vector.<IMessageDataWrapper>(0);
               }
               _SafeStr_7830.push(_lastProcessedMessage);
            }
            else
            {
               var _loc3_:Array = parseReceivedMessage(_lastProcessedMessage);
            }
         }
      }
      
      [SecureSWF(controlFlow="0")]
      public function processReceivedData() : void
      {
         if(disposed)
         {
            return;
         }
         try
         {
            processData();
         }
         catch(e:Error)
         {
            if(_SafeStr_6877 && _lastProcessedMessage)
            {
               _SafeStr_6877.messageParseError(_lastProcessedMessage);
            }
            if(!disposed)
            {
               throw e;
            }
         }
      }
      
      private function splitReceivedMessages() : Array
      {
         var _loc1_:ByteArray = null;
         _SafeStr_6766.position = 0;
         if(_SafeStr_6766.bytesAvailable == 0)
         {
            return [];
         }
         var _loc2_:Array = _SafeStr_8228.splitMessages(_SafeStr_6766,this);
         if(_SafeStr_6766.bytesAvailable == 0)
         {
            _SafeStr_6766 = new ByteArray();
         }
         else if(_SafeStr_6766.position > 0)
         {
            _loc1_ = new ByteArray();
            _loc1_.writeBytes(_SafeStr_6766,_SafeStr_6766.position);
            _SafeStr_6766 = _loc1_;
         }
         return _loc2_;
      }
      
      private function parseReceivedMessage(param1:IMessageDataWrapper) : Array
      {
         var _loc2_:IMessageParser = null;
         var _loc3_:Array = _SafeStr_7195.getMessageEventsForID(param1.getID());
         if(_loc3_ != null)
         {
            _loc2_ = (_loc3_[0] as IMessageEvent).parser;
            try
            {
               _loc2_.flush();
               _loc2_.parse(param1);
            }
            catch(e:Error)
            {
               _SafeCls_114.crash(getKeyValue([[65220,65192,65183,65179],[65185,65185,65252,65167],[65171,65249,65168,65182],[65164,65162,65175,65243],[65169,65163,65173,65160],[65161,65164,65158,65164],[65234,65156,65163,65148],[65147,65164,65157,65158],[65226,65140,65141,65150,65144,65150]],0) + getQualifiedClassName(_loc2_),e.errorID,e);
            }
         }
         return _loc3_;
      }
      
      private function handleReceivedMessage(param1:int, param2:Array) : void
      {
         for each(var _loc3_ in param2)
         {
            _loc3_.connection = this;
            _loc3_.callback.call(null,_loc3_);
         }
      }
      
      public function get connected() : Boolean
      {
         if(_SafeStr_6604 == null)
         {
            return false;
         }
         return _SafeStr_6604.connected;
      }
      
      public function close() : void
      {
         if(_SafeStr_6604 == null)
         {
            return;
         }
         try
         {
            _SafeStr_6604.close();
         }
         catch(e:Error)
         {
         }
      }
      
      private function onRead(param1:ProgressEvent) : void
      {
         if(_SafeStr_6604 == null)
         {
            return;
         }
         _SafeStr_6766.position = _SafeStr_6766.length;
         _SafeStr_6604.readBytes(_SafeStr_6766,_SafeStr_6766.position);
      }
      
      public function getServerToClientEncryption() : IEncryption
      {
         return _SafeStr_8134;
      }
      
      private function onConnect(param1:Event) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65182],[65182,65249,65175,65169,65246]],0) + (getTimer() - _SafeStr_7834));
         dispatchEvent(param1);
      }
      
      private function onClose(param1:Event) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65181,65177,65172],[65185,65185,65252,65178],[65172,65249]],0) + (getTimer() - _SafeStr_7834));
         dispatchEvent(param1);
      }
      
      private function onComplete(param1:Event) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65178,65179,65175],[65178,65184,65168,65182],[65182,65249,65175,65169,65246]],0) + (getTimer() - _SafeStr_7834));
         dispatchEvent(param1);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65207,65188,65189,65170],[65172,65180,65168,65162],[65213,65167,65166,65168],[65164,65245,65171,65165,65242]],0) + (getTimer() - _SafeStr_7834));
         dispatchEvent(param1);
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65217,65210,65219,65173],[65172,65174,65170,65251],[65177,65171,65248]],0) + (getTimer() - _SafeStr_7834));
         switch(param1.type)
         {
            case "ioError":
            case "diskError":
            case "networkError":
            case "verifyError":
         }
         dispatchEvent(param1);
      }
      
      private function onTimeOutTimer(param1:TimerEvent) : void
      {
         _SafeStr_6829.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65206,65184,65179,65186],[65207,65168,65168,65251],[65177,65171,65248,65247]],0) + (getTimer() - _SafeStr_7834));
         var _loc2_:IOErrorEvent = new IOErrorEvent("ioError");
         _loc2_.text = getKeyValue([[65207,65178,65189,65180],[65185,65169,65252,65199],[65177,65172,65179,65168],[65161,65161,65244,65235]],0) + _SafeStr_6829.delay + getKeyValue([[65258,65180,65173,65246],[65240,65253,65204,65172],[65167,65166,65175,65181],[65170,65176,65244,65205],[65169,65159,65171,65152],[65173,65161,65160,65221]],0);
         dispatchEvent(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_60 = "_-zI"
 * @identifier _SafeCls_82 = "_-016"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_5965 = "_-Zk"
 * @identifier _SafeCls_6196 = "_-sw"
 * @identifier _SafeCls_6197 = "_-824"
 * @identifier _SafeCls_6260 = "_-QY"
 * @identifier _SafeStr_6604 = "_-yN"
 * @identifier _SafeStr_6766 = "_-aD"
 * @identifier _SafeStr_6829 = "_-E1R"
 * @identifier _SafeStr_6877 = "_-k1g"
 * @identifier _SafeStr_7195 = "_-z1"
 * @identifier _SafeStr_7532 = "_-E1U"
 * @identifier _SafeStr_7830 = "_-Tt"
 * @identifier _SafeStr_7834 = "_-U10"
 * @identifier _SafeStr_7962 = "_-Ec"
 * @identifier _SafeStr_8134 = "_-bQ"
 * @identifier _SafeStr_8228 = "_-52p"
 * @identifier _SafeStr_9308 = "_-m1J"
 */
