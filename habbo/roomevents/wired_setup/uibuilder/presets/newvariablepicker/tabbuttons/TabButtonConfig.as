package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons
{
   public class TabButtonConfig
   {
      
      private var _SafeStr_9688:int;
      
      private var _assetUri:String;
      
      private var _SafeStr_9427:String;
      
      private var _SafeStr_9477:Function;
      
      public function TabButtonConfig(param1:int, param2:String, param3:String, param4:Function)
      {
         super();
         _SafeStr_9688 = param1;
         _assetUri = param2;
         _SafeStr_9427 = param3;
         _SafeStr_9477 = param4;
      }
      
      public function get tabId() : int
      {
         return _SafeStr_9688;
      }
      
      public function get assetUri() : String
      {
         return _assetUri;
      }
      
      public function get tooltipCaption() : String
      {
         return _SafeStr_9427;
      }
      
      public function get filteredVariables() : Function
      {
         return _SafeStr_9477;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9427 = "_-r1A"
 * @identifier _SafeStr_9477 = "_-Z1m"
 * @identifier _SafeStr_9688 = "_-BG"
 */
