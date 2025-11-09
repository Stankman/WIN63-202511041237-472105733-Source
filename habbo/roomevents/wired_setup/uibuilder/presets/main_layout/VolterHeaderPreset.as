package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class VolterHeaderPreset extends HeaderPreset
   {
      
      private var _namePreset:TextPreset;
      
      public function VolterHeaderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:_SafeCls_6174, param6:int, param7:Function, param8:Function)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override protected function createTopHeaderElement(param1:String, param2:_SafeCls_6174) : WiredUIPreset
      {
         var _loc3_:TextParam = new TextParam(1,true);
         _loc3_.fontSize = _SafeStr_6580.headerNameFontSize;
         _namePreset = _SafeStr_6665.createText(param1,_loc3_);
         return _SafeStr_6665.createSimpleListView(false,[_SafeStr_6665.createBitmapWrapperPreset("wired_type_icons_icon_" + param2.getKey()),_namePreset]);
      }
      
      override public function updateName(param1:String) : void
      {
         _namePreset.text = param1;
         resizeToWidth(_width);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _namePreset = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6665 = "_-ii"
 */
