package com.sulake.core.assets.loaders
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.events.IEventDispatcher;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public interface _SafeCls_70 extends IEventDispatcher, _SafeCls_47
   {
      
      function get url() : String;
      
      function get content() : Object;
      
      function get bytes() : ByteArray;
      
      function get mimeType() : String;
      
      function get bytesLoaded() : uint;
      
      function get bytesTotal() : uint;
      
      function get errorCode() : uint;
      
      function get id() : int;
      
      function load(param1:URLRequest) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_70 = "_-I1R"
 */
