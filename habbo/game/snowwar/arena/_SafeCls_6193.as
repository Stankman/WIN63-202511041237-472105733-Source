package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLevelData;
   
   public interface _SafeCls_6193 extends _SafeCls_47
   {
      
      function initialize(param1:SynchronizedGameArena, param2:GameLevelData) : void;
      
      function get gameArena() : SynchronizedGameArena;
      
      function get roomType() : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6193 = "_-VN"
 */
