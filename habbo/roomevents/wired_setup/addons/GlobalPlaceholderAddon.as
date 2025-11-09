package com.sulake.habbo.roomevents.wired_setup.addons
{
   import _SafePkg_2089.SharedGlobalPlaceholder;
   import _SafePkg_2089.SharedGlobalPlaceholderList;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedDropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.utils.Dictionary;
   
   public class GlobalPlaceholderAddon extends DefaultAddonType
   {
      
      private var _SafeStr_7714:PlaceholderNameSection;
      
      private var _SafeStr_7719:RadioGroupPreset;
      
      private var _SafeStr_8547:TextInputPreset;
      
      private var _roomDropdown:NamedDropdownPreset;
      
      private var _placeholderDropdown:NamedDropdownPreset;
      
      private var _SafeStr_7674:SharedGlobalPlaceholderList;
      
      private var _SafeStr_7871:String;
      
      public function GlobalPlaceholderAddon()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474.GLOBAL_PLACEHOLDER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7714 = param1.createPlaceholderNameSection(l("texts.placeholder_name"),"$");
         _SafeStr_8547 = param1.createTextInput(new TextInputParam("",100));
         _roomDropdown = param1.createNamedDropdown(new DropdownParam(l("room_selection.tooltip"),null,initPlaceholdersForRoom),l("room_selection"));
         _placeholderDropdown = param1.createNamedDropdown(new DropdownParam(l("placeholder_selection.tooltip"),null,onPlaceholderSelected),l("placeholder_selection"));
         _SafeStr_7719 = param1.createRadioGroup([new RadioButtonParam(0,l("from_value"),null,_SafeStr_8547),new RadioButtonParam(1,l("from_another_room"),null,param1.createSimpleListView(true,[_roomDropdown,_placeholderDropdown]))]);
         var _loc4_:SectionPreset = param1.createSection(l("choose_type"),_SafeStr_7719);
         param3.addElements(_SafeStr_7714,_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_7871 = null;
         var _loc4_:int = param1.getInt(0);
         var _loc3_:String = param1.getString(0);
         _SafeStr_7714.placeholderName = _loc3_;
         _SafeStr_7674 = param1.wiredContext.referencePlaceholderList;
         _SafeStr_7719.setOptionDisabled(1,_SafeStr_7674 == null);
         _SafeStr_7719.setOptionDisabled(0,_SafeStr_7674 == null && _loc4_ == 1);
         _SafeStr_7719.selected = _loc4_;
         _roomDropdown.reset();
         _placeholderDropdown.reset();
         if(_loc4_ == 0)
         {
            _SafeStr_8547.text = param1.getString(1);
            if(_SafeStr_7674 != null)
            {
               _roomDropdown.reinit(findRooms(),-1);
            }
         }
         else
         {
            _SafeStr_8547.text = "";
            var _loc2_:String = param1.getString(1);
            var _loc5_:int = param1.getInt(2);
            _roomDropdown.reinit(findRooms(),0);
            initPlaceholdersForRoom(_roomDropdown.selected,null);
            _SafeStr_7871 = _placeholderDropdown.selected?.displayString;
         }
      }
      
      private function initPlaceholdersForRoom(param1:ExpandableDropdownOption, param2:String = null) : void
      {
         if(param1 == null)
         {
            _placeholderDropdown.reset();
            return;
         }
         var _loc4_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         var _loc3_:int = -1;
         if(_SafeStr_7674 != null)
         {
            for each(var _loc5_ in _SafeStr_7674.sharedPlaceholders)
            {
               if(_loc5_.roomId == param1.id)
               {
                  if(param2 != null && _loc5_.placeholderName == param2)
                  {
                     _loc3_ = int(_loc4_.length);
                  }
                  _loc4_.push(new ExpandableDropdownOption(_loc4_.length,_loc5_.placeholderName));
               }
            }
         }
         _placeholderDropdown.reinit(_loc4_,_loc3_);
      }
      
      private function onPlaceholderSelected(param1:ExpandableDropdownOption) : void
      {
         if(_SafeStr_7714.placeholderName.length == 0 || _SafeStr_7871 != null && _SafeStr_7871 == _SafeStr_7714.placeholderName)
         {
            _SafeStr_7714.placeholderName = param1?.displayString;
         }
         _SafeStr_7871 = _placeholderDropdown.selected?.displayString;
      }
      
      private function findRooms() : Vector.<ExpandableDropdownOption>
      {
         var placeholder:SharedGlobalPlaceholder;
         var options:Dictionary = new Dictionary();
         var result:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         if(_SafeStr_7674 != null)
         {
            for each(placeholder in _SafeStr_7674.sharedPlaceholders)
            {
               if(!(placeholder.roomId in options))
               {
                  result.push(new ExpandableDropdownOption(placeholder.roomId,placeholder.roomName));
               }
               options[placeholder.roomId] = true;
            }
         }
         result.sort(function(param1:String, param2:String):int
         {
            return param1.localeCompare(param2);
         });
         return result;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7719.selected,0,_SafeStr_7719.selected == 0 ? 0 : _roomDropdown.selectedId];
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:String = _SafeStr_7714.placeholderName + "\t";
         if(_SafeStr_7719.selected == 0)
         {
            _loc1_ += _SafeStr_8547.text;
         }
         else if(_placeholderDropdown.selected != null)
         {
            _loc1_ += _placeholderDropdown.selected.displayString;
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_7674 = "_-SJ"
 * @identifier _SafeStr_7714 = "_-e16"
 * @identifier _SafeStr_7719 = "_-oA"
 * @identifier _SafeStr_7871 = "_-s1K"
 * @identifier _SafeStr_8547 = "_-el"
 */
