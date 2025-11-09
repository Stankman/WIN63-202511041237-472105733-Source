package com.sulake.habbo.help.cfh.registry.instantmessage
{
   public class InstantMessageRegistryItem
   {
      
      private var _index:int;
      
      private var _SafeStr_2533:int;
      
      private var _username:String = "";
      
      private var _SafeStr_9865:String = "";
      
      private var _chatTime:Date;
      
      private var _selected:Boolean;
      
      public function InstantMessageRegistryItem(param1:int, param2:int, param3:String, param4:String)
      {
         super();
         _index = param1;
         _SafeStr_2533 = param2;
         _username = param3;
         _SafeStr_9865 = param4;
         _selected = false;
         _chatTime = new Date();
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _username;
      }
      
      public function get text() : String
      {
         return _SafeStr_9865;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
      }
      
      public function get chatTime() : Date
      {
         return _chatTime;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_9865 = "_-C23"
 */
