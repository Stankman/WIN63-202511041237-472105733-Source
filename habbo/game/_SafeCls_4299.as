package com.sulake.habbo.game
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.habbo.room.events.RoomObjectTileMouseEvent;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_4299 extends IUnknown
   {
      
      function initGameDirectoryConnection() : void;
      
      function startSnowWarGame(param1:String) : void;
      
      function startQuickSnowWarGame() : void;
      
      function onSnowWarArenaSessionEnded() : void;
      
      function get events() : IEventDispatcher;
      
      function handleClickOnTile(param1:RoomObjectTileMouseEvent) : void;
      
      function handleClickOnHuman(param1:int, param2:Boolean, param3:Boolean) : void;
      
      function generateChecksumMismatch() : void;
      
      function handleMouseOverOnHuman(param1:int, param2:Boolean, param3:Boolean) : void;
      
      function get gameCenterEnabled() : Boolean;
      
      function get isHotelClosed() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4299 = "_-k1A"
 */
