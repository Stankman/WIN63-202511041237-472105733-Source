package com.sulake.room.object
{
   import com.sulake.core.utils._SafeCls_58;
   
   public interface IRoomObjectModelController extends IRoomObjectModel
   {
      
      function setNumber(param1:String, param2:Number, param3:Boolean = false) : void;
      
      function setString(param1:String, param2:String, param3:Boolean = false) : void;
      
      function setNumberArray(param1:String, param2:Array, param3:Boolean = false) : void;
      
      function setStringArray(param1:String, param2:Array, param3:Boolean = false) : void;
      
      function setStringToStringMap(param1:String, param2:_SafeCls_58, param3:Boolean = false) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 */
