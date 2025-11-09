package com.sulake.habbo.communication
{
   import _SafePkg_79._SafeCls_78;
   import com.hurlant.math.BigInteger;
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication._SafeCls_82;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.connection._SafeCls_60;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.handshake._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageConfiguration;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.habbo.communication.encryption.ArcFour;
   import com.sulake.habbo.communication.encryption.DiffieHellman;
   import com.sulake.iid.IIDCoreCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboCommunicationManager extends _SafeCls_54 implements _SafeCls_59, _SafeCls_60
   {
      
      private static const DEFAULT_CONNECTION_ATTEMPTS:int = 2;
      
      private var _communication:_SafeCls_82;
      
      private var _SafeStr_2387:IMessageConfiguration = new _SafeCls_72();
      
      private var _SafeStr_3404:String = "";
      
      private var _SafeStr_2184:Array = [];
      
      private var _SafeStr_3604:Boolean = true;
      
      private var _SafeStr_2173:int = -1;
      
      private var _SafeStr_2897:Timer = new Timer(100,1);
      
      private var _SafeStr_2255:int = 1;
      
      private var _SafeStr_2147:String = "";
      
      private var _SafeStr_3438:Boolean = false;
      
      private var _SafeStr_3221:Boolean = false;
      
      private var _a4:Array = [65191,65178,65178,65177,65185];
      
      private var _SafeStr_2382:Array = [];
      
      private var _SafeStr_2195:_SafeCls_80;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_3705:int = 0;
      
      private var _requiresInitialRetryAttempt:Boolean = true;
      
      public function HabboCommunicationManager(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         param1.events.addEventListener("unload",unloading);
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
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDCoreCommunicationManager(),function(param1:_SafeCls_82):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboConfigurationManager(),null,false,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }])]);
      }
      
      private function onAuthenticated(param1:Event) : void
      {
         _SafeStr_2139.isAuthenticated();
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         _SafeStr_2139.isConfigured();
      }
      
      public function disconnect() : void
      {
         if(_SafeStr_2139)
         {
            _SafeStr_2139.close();
         }
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_2139;
      }
      
      public function get mode() : int
      {
         return 0;
      }
      
      public function set mode(param1:int) : void
      {
         _SafeStr_3705 = param1;
      }
      
      public function get port() : int
      {
         if(_SafeStr_2184.length == 0 || _SafeStr_2173 < 0 || _SafeStr_2173 >= _SafeStr_2184.length)
         {
            return 0;
         }
         return _SafeStr_2184[_SafeStr_2173];
      }
      
      public function get suggestedLoginActions() : Array
      {
         return _SafeStr_2382;
      }
      
      public function set suggestedLoginActions(param1:Array) : void
      {
         _SafeStr_2382 = param1;
      }
      
      override protected function initComponent() : void
      {
         context.events.addEventListener("HABBO_CONNECTION_EVENT_AUTHENTICATED",onAuthenticated);
         _SafeStr_2139 = _communication.createConnection(this);
         _SafeStr_2139.registerMessageClasses(_SafeStr_2387);
         _SafeStr_2139.addListener("ioError",onIOError);
         _SafeStr_2139.addListener("securityError",onSecurityError);
         _SafeStr_2139.addListener("connect",onConnect);
         updateHostParameters();
         if(_SafeStr_3221)
         {
            nextPort();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_2139)
         {
            _SafeStr_2139.dispose();
            _SafeStr_2139 = null;
         }
         if(_SafeStr_2195)
         {
            _SafeStr_2195.dispose();
            _SafeStr_2195 = null;
         }
         super.dispose();
      }
      
      public function updateHostParameters() : void
      {
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc10_:Array = [65162,65162,65158,65155];
         var _loc9_:Array = [65234,65174,65168,65175,65165,65229];
         var _loc2_:Array = [65170,65162,65157,65155];
         var _loc1_:Array = [65186,65168,65178,65171,65171];
         var _loc5_:String = getProperty(getKeyValue([_a4,_loc1_,_loc9_,_loc2_],0),null);
         if(_loc5_ == null)
         {
            _SafeCls_114.crash(getKeyValue([_a4,_loc1_,_loc9_,_loc2_],0),30);
            return;
         }
         _loc4_ = [];
         _loc7_ = 1;
         while(_loc7_ < 5)
         {
            _loc5_ = _loc5_.substring(0,_loc5_.length - _loc7_);
            switch(_loc7_ - 1)
            {
               case 0:
                  _loc4_.push(_a4);
                  break;
               case 1:
                  _loc4_.push(_loc1_);
                  break;
               case 2:
                  _loc4_.push(_loc9_);
                  break;
               case 3:
                  _loc4_.push(_loc10_);
            }
            _loc7_++;
         }
         var _loc6_:String = getProperty(getKeyValue(_loc4_,0),null);
         _SafeCls_114.crash(getKeyValue([_a4,_loc1_,_loc9_,_loc10_],0),30);
      }
      
      public function renewSocket() : void
      {
         _SafeStr_2255 = 1;
         _requiresInitialRetryAttempt = true;
         if(_SafeStr_2139 != null)
         {
            _SafeStr_2139.createSocket();
         }
      }
      
      public function initConnection(param1:String) : void
      {
         var _loc2_:* = param1;
         if("habbo" === _loc2_)
         {
            if(_SafeStr_2139 == null)
            {
               _SafeCls_114.crash("Tried to connect to proxy but connection was null",30);
               return;
            }
            _SafeStr_3221 = true;
            if(allRequiredDependenciesInjected)
            {
               nextPort();
            }
         }
      }
      
      public function addHabboConnectionMessageEvent(param1:IMessageEvent) : IMessageEvent
      {
         if(_SafeStr_2139)
         {
            _SafeStr_2139.addMessageEvent(param1);
         }
         return param1;
      }
      
      public function removeHabboConnectionMessageEvent(param1:IMessageEvent) : void
      {
         if(_SafeStr_2139)
         {
            _SafeStr_2139.removeMessageEvent(param1);
         }
      }
      
      public function connectionInit(param1:String, param2:int) : void
      {
         ErrorReportStorage.setParameter("host",param1);
         ErrorReportStorage.setParameter("port",String(param2));
      }
      
      public function messageReceived(param1:String) : void
      {
         ErrorReportStorage.setParameter("rece_msg_time",String(new Date().getTime()));
         if(_SafeStr_2147.length > 0)
         {
            _SafeStr_2147 += ",R:" + param1;
         }
         else
         {
            _SafeStr_2147 = "R:" + param1;
         }
         if(_SafeStr_2147.length > 150)
         {
            _SafeStr_2147 = _SafeStr_2147.substring(_SafeStr_2147.length - 150);
         }
      }
      
      public function messageSent(param1:String) : void
      {
         ErrorReportStorage.setParameter("sent_msg_time",String(new Date().getTime()));
         if(_SafeStr_2147.length > 0)
         {
            _SafeStr_2147 += ",S:" + param1;
         }
         else
         {
            _SafeStr_2147 = "S:" + param1;
         }
         if(_SafeStr_2147.length > 150)
         {
            _SafeStr_2147 = _SafeStr_2147.substring(_SafeStr_2147.length - 150);
         }
      }
      
      public function messageParseError(param1:IMessageDataWrapper) : void
      {
         ErrorReportStorage.setParameter("sent_msg_data",(param1 as Object).toString());
         ErrorReportStorage.addDebugData("MESSAGE_QUEUE",_SafeStr_2147);
      }
      
      public function setMessageQueueErrorDebugData() : void
      {
         ErrorReportStorage.addDebugData("MESSAGE_QUEUE",_SafeStr_2147);
      }
      
      public function initializeEncryption() : IEncryption
      {
         return new ArcFour();
      }
      
      public function set tcpNoDelay(param1:Boolean) : void
      {
         _SafeStr_3604 = param1;
      }
      
      public function initializeKeyExchange(param1:BigInteger, param2:BigInteger) : _SafeCls_76
      {
         return new DiffieHellman(param1,param2);
      }
      
      private function nextPort() : void
      {
         if(!_SafeStr_2139)
         {
            return;
         }
         if(_SafeStr_2139.connected)
         {
            return;
         }
         _SafeStr_2173 = _SafeStr_2173 + 1;
         if(_SafeStr_2173 >= _SafeStr_2184.length)
         {
            ErrorReportStorage.addDebugData("ConnectionRetry","Connection attempt " + _SafeStr_2255);
            _SafeStr_2255 = _SafeStr_2255 + 1;
            var _loc1_:int = 2;
            if(_SafeStr_2184.length == 1)
            {
               _loc1_++;
            }
            if(_SafeStr_2255 > 0)
            {
               if(_SafeStr_3438)
               {
                  return;
               }
               _SafeStr_3438 = true;
               _SafeCls_114.error("Connection failed to host and ports",true,30);
               return;
            }
            _SafeStr_2173 = 0;
         }
         _SafeStr_2139.timeout = _SafeStr_2255 * 10000;
         _SafeStr_2139.init(_SafeStr_3404 + getKeyValue([[65244,65185,65191,65189,65188],[65174,65238,65184],[65171,65172]],0),_SafeStr_2184[_SafeStr_2173],_SafeStr_3604);
         if(_requiresInitialRetryAttempt)
         {
            _SafeStr_2173 = _SafeStr_2173 - 1;
            _requiresInitialRetryAttempt = false;
         }
      }
      
      private function tryNextPort() : void
      {
         _SafeStr_2897.addEventListener("timer",onTryNextPort);
         _SafeStr_2897.start();
      }
      
      private function unloading(param1:Event) : void
      {
         if(_SafeStr_2139)
         {
            _SafeStr_2139.send(new _SafeCls_78());
         }
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         switch(param1.type)
         {
            case "ioError":
            case "diskError":
            case "networkError":
            case "verifyError":
         }
         ErrorReportStorage.addDebugData("Communication IO Error","IOError " + param1.type + " on connect: " + param1.text + ". Port was " + _SafeStr_2184[_SafeStr_2173]);
         tryNextPort();
      }
      
      private function onConnect(param1:Event) : void
      {
         ErrorReportStorage.addDebugData("Connection","Connected with " + _SafeStr_2255 + " attempts");
      }
      
      private function onTryNextPort(param1:TimerEvent) : void
      {
         nextPort();
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         ErrorReportStorage.addDebugData("Communication Security Error","SecurityError on connect: " + param1.text + ". Port was " + _SafeStr_2184[_SafeStr_2173]);
         tryNextPort();
      }
      
      public function createHabboWebApiSession(param1:_SafeCls_67, param2:String) : _SafeCls_80
      {
         if(_SafeStr_2195 != null)
         {
            resetHabboWebApiSession();
         }
         var _loc3_:HabboWebApiSession = new HabboWebApiSession(param2);
         _loc3_.addListener(param1);
         _SafeStr_2195 = _loc3_;
         events.dispatchEvent(new Event("HABBO_POCKET_SESSION_CREATED"));
         return _loc3_;
      }
      
      public function getHabboWebApiSession() : _SafeCls_80
      {
         return _SafeStr_2195;
      }
      
      public function resetHabboWebApiSession() : void
      {
         if(_SafeStr_2195)
         {
            _SafeStr_2195.dispose();
            _SafeStr_2195 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_60 = "_-zI"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_67 = "_-m6"
 * @identifier _SafeCls_72 = "_-72X"
 * @identifier _SafeCls_76 = "_-q1Y"
 * @identifier _SafeCls_78 = "_-p16"
 * @identifier _SafeCls_80 = "_-82I"
 * @identifier _SafeCls_82 = "_-016"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafePkg_79 = "_-a1T"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2147 = "_-61Z"
 * @identifier _SafeStr_2173 = "_-D1b"
 * @identifier _SafeStr_2184 = "_-B1r"
 * @identifier _SafeStr_2195 = "_-Q0"
 * @identifier _SafeStr_2255 = "_-71i"
 * @identifier _SafeStr_2382 = "_-Ts"
 * @identifier _SafeStr_2387 = "_-42D"
 * @identifier _SafeStr_2897 = "_-T1d"
 * @identifier _SafeStr_3221 = "_-L4"
 * @identifier _SafeStr_3404 = "_-5Q"
 * @identifier _SafeStr_3438 = "_-N1w"
 * @identifier _SafeStr_3604 = "_-6C"
 * @identifier _SafeStr_3705 = "_-T2"
 */
