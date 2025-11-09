package com.sulake.habbo.sound
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public interface _SafeCls_6240 extends _SafeCls_47
   {
      
      function get priority() : int;
      
      function get length() : int;
      
      function get playPosition() : int;
      
      function get nowPlayingSongId() : int;
      
      function get isPlaying() : Boolean;
      
      function getEntry(param1:int) : ISongInfo;
      
      function requestPlayList() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6240 = "_-j1P"
 */
