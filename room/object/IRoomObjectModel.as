package com.sulake.room.object
{
   import com.sulake.core.utils._SafeCls_58;
   
   public interface IRoomObjectModel
   {
      
      function hasNumber(param1:String) : Boolean;
      
      function hasNumberArray(param1:String) : Boolean;
      
      function hasString(param1:String) : Boolean;
      
      function hasStringArray(param1:String) : Boolean;
      
      function getNumber(param1:String) : Number;
      
      function getString(param1:String) : String;
      
      function getNumberArray(param1:String) : Array;
      
      function getStringArray(param1:String) : Array;
      
      function getUpdateID() : int;
      
      function getStringToStringMap(param1:String) : _SafeCls_58;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 */
