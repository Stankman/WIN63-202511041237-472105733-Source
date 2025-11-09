package com.sulake.habbo.roomevents.wired_setup.uibuilder
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   
   public class WiredUIBuilderMock extends WiredUIBuilder
   {
      
      public function WiredUIBuilderMock(param1:HabboUserDefinedRoomEvents)
      {
         super(param1,null,"",0,false);
      }
      
      override public function addElements(... rest) : void
      {
         for each(var _loc2_ in rest)
         {
            _SafeStr_7908.push(_loc2_);
         }
      }
      
      public function get buildingElements() : Array
      {
         return _SafeStr_7908;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7908 = "_-sC"
 */
