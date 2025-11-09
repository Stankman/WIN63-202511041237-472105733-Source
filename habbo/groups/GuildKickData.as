package com.sulake.habbo.groups
{
   public class GuildKickData
   {
      
      private var _SafeStr_9565:int;
      
      private var _SafeStr_9660:int;
      
      private var _SafeStr_9818:Boolean;
      
      public function GuildKickData(param1:int, param2:int, param3:Boolean = false)
      {
         super();
         _SafeStr_9565 = param1;
         _SafeStr_9660 = param2;
         _SafeStr_9818 = param3;
      }
      
      public function get kickTargetId() : int
      {
         return _SafeStr_9565;
      }
      
      public function get kickGuildId() : int
      {
         return _SafeStr_9660;
      }
      
      public function get targetBlocked() : Boolean
      {
         return _SafeStr_9818;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9565 = "_-I1w"
 * @identifier _SafeStr_9660 = "_-e1V"
 * @identifier _SafeStr_9818 = "_-Y1R"
 */
