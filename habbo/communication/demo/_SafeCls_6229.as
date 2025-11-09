package com.sulake.habbo.communication.demo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_4294;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6165;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.CommunicationUtils;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.Socket;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6229 extends EventDispatcherWrapper
   {
      
      public static const ENVIRONMENT_SELECTED_EVENT:String = "ENVIRONMENT_SELECTED_EVENT";
      
      private var _SafeStr_7947:_SafeCls_53;
      
      private var _windowManager:_SafeCls_4294;
      
      private var _SafeStr_9200:_SafeCls_55;
      
      private var _SafeStr_10019:_SafeCls_5959;
      
      private var _SafeStr_7535:int;
      
      private var _SafeStr_6905:_SafeCls_6165;
      
      private var _SafeStr_8823:String;
      
      public function _SafeCls_6229(param1:_SafeCls_6165, param2:_SafeCls_53, param3:_SafeCls_4294, param4:_SafeCls_55)
      {
         super();
         _SafeStr_7947 = param2;
         _windowManager = param3;
         _SafeStr_9200 = param4;
         _SafeStr_6905 = param1;
         init();
      }
      
      public function get selectedEnvironment() : String
      {
         return _SafeStr_8823;
      }
      
      override public function dispose() : void
      {
         _SafeStr_6905 = null;
         super.dispose();
      }
      
      private function getAvailableEnvironments() : Array
      {
         return _SafeStr_7947.getProperty("live.environment.list").split("/");
      }
      
      private function createListItem(param1:String) : _SafeCls_5959
      {
         var _loc2_:XmlAsset = _SafeStr_9200.getAssetByName(param1) as XmlAsset;
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function init() : void
      {
         _SafeStr_10019 = createListItem("login_environment_list_item");
         var _loc3_:Array = getAvailableEnvironments();
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         _loc1_ = _loc1_ == null ? "d63" : _loc1_;
         var _loc4_:Array = getEnvironmentNames(_loc3_);
         _SafeStr_8823 = _loc1_;
         var _loc7_:int = _SafeStr_6905.numMenuItems;
         var _loc5_:int = 0;
         while(0 < _loc7_)
         {
            _SafeStr_6905.removeMenuItemAt(0);
            _loc5_++;
         }
         for each(var _loc2_ in _loc4_)
         {
            var _loc6_:_SafeCls_5986 = _SafeStr_10019.clone() as _SafeCls_5986;
            _loc6_.findChildByName("title").caption = _loc2_;
            _SafeStr_6905.addMenuItem(null);
         }
         _SafeStr_6905.selection = _loc3_.indexOf(_loc1_);
         _SafeStr_6905.procedure = dropMenuEventHandler;
         _SafeStr_7535 = -1;
         testEnvironmentAvailable(false);
      }
      
      private function testEnvironmentAvailable(param1:Boolean) : void
      {
         var environmentIds:Array;
         var window:_SafeCls_5986;
         var environment:String;
         var host:String;
         var ports:Array;
         var socket:Socket;
         var lastEnvironmentConnected:Boolean = param1;
         if(_disposed || _SafeStr_6905 == null || Boolean(_SafeStr_6905.disposed))
         {
            return;
         }
         environmentIds = getAvailableEnvironments();
         if(_SafeStr_6905 && _SafeStr_7535 > -1 && _SafeStr_7535 < _SafeStr_6905.numMenuItems)
         {
            window = _SafeStr_6905.getMenuItemAt(_SafeStr_7535) as _SafeCls_5986;
            (window.findChildByName("icon") as IStaticBitmapWrapperWindow).assetUri = lastEnvironmentConnected ? "help_accept_icon" : "help_decline_icon";
         }
         _SafeStr_7535 = _SafeStr_7535 + 1;
         if(_SafeStr_7535 >= environmentIds.length)
         {
            return;
         }
         environment = environmentIds[_SafeStr_7535];
         host = _SafeStr_7947.getProperty("connection.info.host." + environment);
         ports = _SafeStr_7947.getProperty("connection.info.port." + environment).split(",");
         socket = new Socket();
         socket.addEventListener("connect",function(param1:Event):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(true);
         });
         socket.addEventListener("complete",function(param1:Event):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("close",function(param1:Event):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("socketData",function(param1:ProgressEvent):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("securityError",function(param1:SecurityErrorEvent):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(false);
         });
         socket.addEventListener("ioError",function(param1:IOErrorEvent):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(false);
         });
         socket.connect(host,ports[0]);
      }
      
      private function getEnvironmentNames(param1:Array) : Array
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(getEnvironmentName(_loc2_));
         }
         return _loc3_;
      }
      
      public function getEnvironmentName(param1:String) : String
      {
         var _loc3_:* = param1;
         var _loc2_:String = "connection.info.name." + param1;
         if(_SafeStr_7947.propertyExists(_loc2_))
         {
            _loc3_ = _SafeStr_7947.getProperty(_loc2_);
         }
         else
         {
            _SafeCls_48.log("Could not find name for environment: " + param1);
         }
         return _loc3_;
      }
      
      private function dropMenuEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc4_:Array = getAvailableEnvironments();
         var _loc5_:int = _SafeStr_6905.selection;
         var _loc3_:String = _loc4_[_loc5_];
         _SafeStr_8823 = _loc3_;
         dispatchEvent(new Event("ENVIRONMENT_SELECTED_EVENT"));
         param1.stopPropagation();
         param1.stopImmediatePropagation();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4294 = "_-21i"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6165 = "_-X4"
 * @identifier _SafeCls_6229 = "_-R1R"
 * @identifier _SafeStr_6905 = "_-q1a"
 * @identifier _SafeStr_7535 = "_-O2A"
 * @identifier _SafeStr_7947 = "_-N2i"
 * @identifier _SafeStr_8823 = "_-422"
 * @identifier _SafeStr_9200 = "_-D1x"
 * @identifier _SafeStr_10019 = "_-12W"
 */
