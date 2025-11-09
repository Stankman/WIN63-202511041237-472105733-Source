package com.sulake.habbo.navigator.domain
{
   import com.sulake.core.window._SafeCls_5986;
   
   public class RoomLayout
   {
      
      private var _SafeStr_2467:int;
      
      private var _SafeStr_9571:int;
      
      private var _name:String;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      public function RoomLayout(param1:int, param2:int, param3:String)
      {
         super();
         _SafeStr_2467 = param1;
         _SafeStr_9571 = param2;
         _name = param3;
      }
      
      public function get requiredClubLevel() : int
      {
         return _SafeStr_2467;
      }
      
      public function get tileSize() : int
      {
         return _SafeStr_9571;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         _SafeStr_6543 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_9571 = "_-9c"
 */
