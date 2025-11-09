package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import flash.events.Event;
   
   public interface _SafeCls_6075
   {
      
      function dispose() : void;
      
      function init() : void;
      
      function closed() : void;
      
      function dispatchWidgetEvent(param1:Event) : Boolean;
      
      function get window() : _SafeCls_5986;
      
      function get viewer() : _SafeCls_6097;
      
      function get pageId() : int;
      
      function get offers() : Vector.<_SafeCls_5979>;
      
      function get localization() : _SafeCls_6060;
      
      function get layoutCode() : String;
      
      function get hasLinks() : Boolean;
      
      function get links() : Array;
      
      function selectOffer(param1:int) : void;
      
      function replaceOffers(param1:Vector.<_SafeCls_5979>, param2:Boolean = false) : void;
      
      function updateLimitedItemsLeft(param1:int, param2:int) : void;
      
      function get acceptSeasonCurrencyAsCredits() : Boolean;
      
      function get allowDragging() : Boolean;
      
      function set searchPageId(param1:int) : void;
      
      function get mode() : int;
      
      function get isBuilderPage() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6060 = "_-m0"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6097 = "_-as"
 */
