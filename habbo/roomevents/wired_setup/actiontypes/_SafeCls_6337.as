package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextualButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6337 extends DefaultActionType
   {
      
      private var _section1:SectionPreset;
      
      private var _SafeStr_9080:DropdownPreset;
      
      private var _section2:SectionPreset;
      
      private var _SafeStr_8695:TextInputPreset;
      
      public function _SafeCls_6337()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467._SafeStr_10206;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6467._SafeStr_10198;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_9080.selectedId);
         return _loc1_;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_8695.text;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_9080.selectedId = param1.getInt(0);
         _SafeStr_8695.text = param1.stringParam;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:TextualButtonPreset = param1.createTextualButtonPreset("${wiredfurni.params.write_to_logs.view}",viewLogsCallback);
         var _loc5_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc5_.push(new ExpandableDropdownOption(0,"${wiredfurni.params.write_to_logs.log_level.0}"));
         _loc5_.push(new ExpandableDropdownOption(1,"${wiredfurni.params.write_to_logs.log_level.1}"));
         _loc5_.push(new ExpandableDropdownOption(2,"${wiredfurni.params.write_to_logs.log_level.2}"));
         _loc5_.push(new ExpandableDropdownOption(3,"${wiredfurni.params.write_to_logs.log_level.3}"));
         _SafeStr_9080 = param1.createDropdown(new DropdownParam("${wiredfurni.params.write_to_logs.log_level.title}",_loc5_));
         _section1 = param1.createSection("${wiredfurni.params.write_to_logs.log_level.title}",_SafeStr_9080);
         _SafeStr_8695 = param1.createTextInput(new TextInputParam("",400));
         _section2 = param1.createSection("${wiredfurni.params.write_to_logs.log_message.title}",_SafeStr_8695);
         param3.addElements(_loc4_.alignCenter(),_section1,_section2);
      }
      
      private function viewLogsCallback() : void
      {
         roomEvents.context.createLinkEvent("wiredmenu/logs");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6337 = "_-01W"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafeStr_8695 = "_-J2w"
 * @identifier _SafeStr_9080 = "_-P"
 * @identifier _SafeStr_10198 = "_-610"
 * @identifier _SafeStr_10206 = "_-s2"
 */
