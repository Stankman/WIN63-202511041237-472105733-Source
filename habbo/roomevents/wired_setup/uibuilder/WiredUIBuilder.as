package com.sulake.habbo.roomevents.wired_setup.uibuilder
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class WiredUIBuilder
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_6580:WiredStyle;
      
      private var _SafeStr_6665:PresetManager;
      
      private var _SafeStr_8669:Function;
      
      private var _holderKey:String;
      
      private var _SafeStr_3163:int;
      
      private var _frame:FramePreset;
      
      protected var _SafeStr_7908:Array;
      
      private var _SafeStr_9825:Boolean;
      
      public function WiredUIBuilder(param1:HabboUserDefinedRoomEvents, param2:Function, param3:String, param4:int, param5:Boolean = false)
      {
         super();
         _roomEvents = param1;
         _SafeStr_6580 = _roomEvents.wiredCtrl.wiredStyle;
         _SafeStr_6665 = _roomEvents.wiredCtrl.presetManager;
         _SafeStr_8669 = param2;
         _SafeStr_9825 = param5;
         _holderKey = param3;
         _SafeStr_3163 = param4;
         _SafeStr_7908 = [];
      }
      
      public function addElements(... rest) : void
      {
         for each(var _loc2_ in rest)
         {
            _SafeStr_7908.push(_loc2_);
         }
      }
      
      public function get frame() : FramePreset
      {
         return _frame;
      }
      
      public function build(param1:Number = 1) : void
      {
         _frame = _SafeStr_6665.createFramePreset(_SafeStr_7908,_SafeStr_8669,_holderKey,_SafeStr_3163,_SafeStr_9825);
         _SafeStr_7908 = null;
         _frame.resizeToWidth(_frame.window.width * param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3163 = "_-qn"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_7908 = "_-sC"
 * @identifier _SafeStr_8669 = "_-Xh"
 * @identifier _SafeStr_9825 = "_-s1T"
 */
