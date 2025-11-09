package com.sulake.habbo.avatar.structure.figure
{
   import com.sulake.core.utils._SafeCls_58;
   
   public interface ISetType
   {
      
      function getPartSet(param1:int) : _SafeCls_6039;
      
      function isMandatory(param1:String, param2:int) : Boolean;
      
      function optionalFromClubLevel(param1:String) : int;
      
      function get type() : String;
      
      function get paletteID() : int;
      
      function get partSets() : _SafeCls_58;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6039 = "_-BW"
 */
