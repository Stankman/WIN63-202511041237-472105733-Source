package com.sulake.core.communication.handshake
{
   public interface _SafeCls_76
   {
      
      function init(param1:String, param2:uint = 16) : Boolean;
      
      function generateSharedKey(param1:String, param2:uint = 16) : String;
      
      function getSharedKey(param1:uint = 16) : String;
      
      function getPublicKey(param1:uint = 16) : String;
      
      function isValidServerPublicKey() : Boolean;
      
      function isValidSharedKey() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-q1Y"
 */
