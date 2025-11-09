package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class UsageInfoSection extends AbstractSectionPreset
   {
      
      private var _SafeStr_3383:TextPreset;
      
      public function UsageInfoSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:Boolean = false)
      {
         super(param1,param2,param3);
         var _loc6_:TextParam = new TextParam(1);
         _loc6_.textColor = param3.softTextColor;
         _SafeStr_3383 = param2.createText(param4,_loc6_);
         initializeSection(l("general_box_info"),_SafeStr_3383,param5 ? SectionParam.COLLAPSED : SectionParam._SafeStr_8521);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_3383 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3383 = "_-62"
 * @identifier _SafeStr_8521 = "_-wN"
 */
