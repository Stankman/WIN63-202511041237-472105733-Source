package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements
{
   public class MenuItem implements _SafeCls_6441
   {
      
      private var _name:String;
      
      private var _SafeStr_8376:Function;
      
      private var _SafeStr_9897:String;
      
      private var _hasCheckbox:Boolean;
      
      private var _SafeStr_9464:Function;
      
      public function MenuItem(param1:String, param2:Function, param3:String = "", param4:Boolean = false, param5:Function = null)
      {
         super();
         _name = param1;
         _SafeStr_8376 = param2;
         _SafeStr_9897 = param3;
         _hasCheckbox = param4;
         _SafeStr_9464 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get onClick() : Function
      {
         return _SafeStr_8376;
      }
      
      public function get tooltip() : String
      {
         return _SafeStr_9897;
      }
      
      public function get hasCheckbox() : Boolean
      {
         return _hasCheckbox;
      }
      
      public function get selectedChange() : Function
      {
         return _SafeStr_9464;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6441 = "_-70"
 * @identifier _SafeStr_8376 = "_-81b"
 * @identifier _SafeStr_9464 = "_-G1j"
 * @identifier _SafeStr_9897 = "_-Ii"
 */
