package com.sulake.habbo.roomevents.wired_menu.tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   
   public class WiredMenuTabConfig
   {
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_9387:Class;
      
      private var _SafeStr_9592:Boolean;
      
      private var _SafeStr_9864:Boolean;
      
      private var _SafeStr_3535:Boolean;
      
      public function WiredMenuTabConfig(param1:String, param2:Class, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_9387 = param2;
         _SafeStr_9592 = param3;
         _SafeStr_9864 = param4;
         _SafeStr_3535 = param5;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get tabButtonName() : String
      {
         return "top_view_" + _SafeStr_2485 + "_button";
      }
      
      public function get containerName() : String
      {
         return _SafeStr_2485 + "_container";
      }
      
      public function get titleLocalizationKey() : String
      {
         return "wiredmenu." + _SafeStr_2485 + ".title";
      }
      
      public function createTab(param1:WiredMenuController, param2:_SafeCls_5986) : _SafeCls_6198
      {
         return new _SafeStr_9387(param1,param2);
      }
      
      public function get isCreateImmediately() : Boolean
      {
         return _SafeStr_9592;
      }
      
      public function get isReusable() : Boolean
      {
         return _SafeStr_9864;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_3535;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6198 = "_-H2k"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3535 = "_-X1s"
 * @identifier _SafeStr_9387 = "_-n1Y"
 * @identifier _SafeStr_9592 = "_-Y1x"
 * @identifier _SafeStr_9864 = "_-Og"
 */
