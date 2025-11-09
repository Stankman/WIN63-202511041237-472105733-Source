package com.sulake.core.runtime
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_73;
   import flash.display.DisplayObjectContainer;
   import flash.events.IEventDispatcher;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_65 extends IUnknown
   {
      
      function get assets() : _SafeCls_55;
      
      function get events() : IEventDispatcher;
      
      function get root() : _SafeCls_65;
      
      function error(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : Boolean;
      
      function getLastErrorMessage() : String;
      
      function debug(param1:String) : void;
      
      function getLastDebugMessage() : String;
      
      function warning(param1:String) : void;
      
      function getLastWarningMessage() : String;
      
      function get displayObjectContainer() : DisplayObjectContainer;
      
      function loadFromFile(param1:URLRequest, param2:LoaderContext) : _SafeCls_73;
      
      function attachComponent(param1:_SafeCls_54, param2:Array) : void;
      
      function detachComponent(param1:_SafeCls_54) : void;
      
      function prepareComponent(param1:Class, param2:uint = 0, param3:ApplicationDomain = null) : IUnknown;
      
      function prepareAssetLibrary(param1:XML, param2:Class) : Boolean;
      
      function registerUpdateReceiver(param1:_SafeCls_75, param2:uint) : void;
      
      function removeUpdateReceiver(param1:_SafeCls_75) : void;
      
      function toXMLString(param1:uint = 0) : String;
      
      function get configuration() : _SafeCls_53;
      
      function set configuration(param1:_SafeCls_53) : void;
      
      function addLinkEventTracker(param1:ILinkEventTracker) : void;
      
      function removeLinkEventTracker(param1:ILinkEventTracker) : void;
      
      function createLinkEvent(param1:String) : void;
      
      function get linkEventTrackers() : Vector.<ILinkEventTracker>;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_73 = "_-ry"
 * @identifier _SafeCls_75 = "_-5a"
 */
