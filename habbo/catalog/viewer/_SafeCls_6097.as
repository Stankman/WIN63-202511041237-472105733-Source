package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IRoomEngine;
   import flash.events.Event;
   
   public interface _SafeCls_6097
   {
      
      function showCatalogPage(param1:int, param2:String, param3:_SafeCls_6060, param4:Vector.<_SafeCls_5979>, param5:int, param6:Boolean) : void;
      
      function dispatchWidgetEvent(param1:Event) : Boolean;
      
      function get catalog() : IHabboCatalog;
      
      function get roomEngine() : IRoomEngine;
      
      function dispose() : void;
      
      function getCurrentLayoutCode() : String;
      
      function get viewerTags() : Array;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_6060 = "_-m0"
 * @identifier _SafeCls_6097 = "_-as"
 */
