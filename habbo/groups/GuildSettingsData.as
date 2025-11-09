package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1443;
   
   public class GuildSettingsData
   {
      
      private var _SafeStr_3024:int = 0;
      
      private var _SafeStr_8617:int = 0;
      
      private var _SafeStr_8042:Boolean = false;
      
      public function GuildSettingsData(param1:_SafeCls_1443 = null)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         _SafeStr_3024 = param1.guildType;
         _SafeStr_8617 = param1.guildRightsLevel;
      }
      
      public function get guildType() : int
      {
         return _SafeStr_3024;
      }
      
      public function set guildType(param1:int) : void
      {
         if(param1 != _SafeStr_3024)
         {
            _SafeStr_8042 = true;
         }
         _SafeStr_3024 = param1;
      }
      
      public function get rightsLevel() : int
      {
         return _SafeStr_8617;
      }
      
      public function set rightsLevel(param1:int) : void
      {
         if(param1 != _SafeStr_8617)
         {
            _SafeStr_8042 = true;
         }
         _SafeStr_8617 = param1;
      }
      
      public function get isModified() : Boolean
      {
         return _SafeStr_8042;
      }
      
      public function resetModified() : void
      {
         _SafeStr_8042 = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1443 = "_-I2S"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_3024 = "_-MY"
 * @identifier _SafeStr_8042 = "_-qO"
 * @identifier _SafeStr_8617 = "_-N2G"
 */
