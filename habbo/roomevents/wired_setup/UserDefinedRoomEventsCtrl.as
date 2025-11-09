package com.sulake.habbo.roomevents.wired_setup
{
   import _SafePkg_162._SafeCls_766;
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2089.AllVariablesInRoom;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.*;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.InputSourcesConf;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.SelectorDefinition;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2073;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2025;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2061;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2024;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1979;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_6250;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.UpdateSelectorMessageComposer;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_770;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_1302;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_503;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_325;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_1199;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_605;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.WiredVariablesSynchronizer;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionType;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionTypes;
   import com.sulake.habbo.roomevents.wired_setup.addons.AddonTypes;
   import com.sulake.habbo.roomevents.wired_setup.conditions.ConditionTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.selectors.SelectorTypes;
   import com.sulake.habbo.roomevents.wired_setup.triggerconfs.TriggerConfs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilderMock;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.AdvancedSettingsWrapperPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FooterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.HeaderPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.InputSourceSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.LegacyInputWrapperPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.IlluminaWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterBlueWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterGreenWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterYellowWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.variables.VariableTypes;
   import com.sulake.habbo.roomevents.wired_setup.variables._SafeCls_6157;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.utils.Dictionary;
   
   public class UserDefinedRoomEventsCtrl implements _SafeCls_6035
   {
      
      public static const UPDATE_MODE_NORMAL:int = 0;
      
      public static const _SafeStr_10437:int = 1;
      
      public static const UPDATE_MODE_SAVE_INTO_OTHER:int = 2;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_9989:TriggerConfs = new TriggerConfs();
      
      private var _SafeStr_10018:ActionTypes = new ActionTypes();
      
      private var _SafeStr_9566:ConditionTypes = new ConditionTypes();
      
      private var _SafeStr_9768:AddonTypes = new AddonTypes();
      
      private var _SafeStr_9970:SelectorTypes = new SelectorTypes();
      
      private var _SafeStr_10008:VariableTypes = new VariableTypes();
      
      private var _SafeStr_7833:Boolean = false;
      
      private var _SafeStr_7397:int = 1;
      
      private var _stuffs1:Dictionary = new Dictionary();
      
      private var _stuffs2:Dictionary = new Dictionary();
      
      private var _SafeStr_6545:_SafeCls_1978;
      
      private var _SafeStr_6577:_SafeCls_6156;
      
      private var _SafeStr_7196:RoomObjectHighLighter;
      
      private var _SafeStr_9781:Boolean = false;
      
      private var _variablesCallback:Function = null;
      
      private var _SafeStr_7130:_SafeCls_58;
      
      private var _SafeStr_7873:WiredStyle;
      
      private var _SafeStr_6665:PresetManager;
      
      private var _configurationCache:Dictionary = new Dictionary();
      
      private var _SafeStr_8759:Dictionary = new Dictionary();
      
      private var _SafeStr_7718:int = 0;
      
      private var _SafeStr_9354:int = -2147483648;
      
      private var _SafeStr_10081:int = -2147483648;
      
      private var _SafeStr_8722:_SafeCls_5986 = null;
      
      private var _SafeStr_8910:_SafeCls_5986 = null;
      
      private var _frame:FramePreset;
      
      private var _headerPreset:HeaderPreset;
      
      private var _selectorOptionsPreset:CheckboxGroupPreset;
      
      private var _furniPicksSectionPreset:SectionPreset;
      
      private var _delayPreset:SliderSection;
      
      private var _advancedSettingsWrapperPreset:AdvancedSettingsWrapperPreset;
      
      private var _SafeStr_6934:RadioGroupPreset;
      
      private var _SafeStr_6718:Vector.<InputSourceSection>;
      
      private var _footerPreset:FooterPreset;
      
      public function UserDefinedRoomEventsCtrl(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_7196 = new RoomObjectHighLighter(param1);
         _SafeStr_6665 = new PresetManager(param1);
         _SafeStr_7130 = new _SafeCls_58();
         _SafeStr_7130.add("volter",new VolterWiredStyle(param1));
         _SafeStr_7130.add("illumina",new IlluminaWiredStyle(param1));
         _SafeStr_7130.add("volter_yellow",new VolterYellowWiredStyle(param1));
         _SafeStr_7130.add("volter_blue",new VolterBlueWiredStyle(param1));
         _SafeStr_7130.add("volter_green",new VolterGreenWiredStyle(param1));
         _SafeStr_7873 = new VolterWiredStyle(param1);
      }
      
      public function stuffAdded(param1:int) : void
      {
         if(activeStuffsDictionary[param1])
         {
            _SafeStr_7196.show(param1,_SafeStr_7833,_SafeStr_7397);
         }
      }
      
      public function stuffSelected(param1:int) : void
      {
         if(_frame == null || _SafeStr_6545 == null)
         {
            return;
         }
         if(_frame.isCopyingIntoMode)
         {
            return;
         }
         if(!isStuffSelectionMode() || !_SafeStr_6545.allowWallFurni && param1 < 0)
         {
            return;
         }
         if(activeStuffsDictionary[param1])
         {
            delete activeStuffsDictionary[param1];
            _SafeStr_7196.hide(param1,_SafeStr_7833,_SafeStr_7397);
         }
         else if(activeStuffsArray.length < _SafeStr_6545.furniLimit)
         {
            activeStuffsDictionary[param1] = true;
            _SafeStr_7196.show(param1,_SafeStr_7833,_SafeStr_7397);
         }
         onStuffsChanged();
      }
      
      private function isStuffSelectionMode() : Boolean
      {
         return _SafeStr_6545 && (_SafeStr_6545.inputSourcesConf.allowFurniSelection() || _SafeStr_6577.forceFurniSelection);
      }
      
      public function get hidePickFurniInstructions() : Boolean
      {
         if(_SafeStr_6545 == null)
         {
            return false;
         }
         if(_SafeStr_6577.forceHidePickFurniInstructions)
         {
            return true;
         }
         return !_SafeStr_6545.inputSourcesConf.isFurniSelectionDefault() && !_SafeStr_6577.forceFurniSelection;
      }
      
      private function resolveHolder() : _SafeCls_6174
      {
         return resolveHolderFor(_SafeStr_6545);
      }
      
      private function resolveHolderFor(param1:_SafeCls_1978) : _SafeCls_6174
      {
         if(param1 as _SafeCls_2024 != null)
         {
            return _SafeStr_9989;
         }
         if(param1 as _SafeCls_2025 != null)
         {
            return _SafeStr_10018;
         }
         if(param1 as _SafeCls_1979 != null)
         {
            return _SafeStr_9566;
         }
         if(param1 as _SafeCls_2073 != null)
         {
            return _SafeStr_9768;
         }
         if(param1 as SelectorDefinition != null)
         {
            return _SafeStr_9970;
         }
         if(param1 as _SafeCls_2061 != null)
         {
            return _SafeStr_10008;
         }
         return null;
      }
      
      private function determineActiveWiredStyle() : WiredStyle
      {
         if(_SafeStr_6545 == null)
         {
            return _SafeStr_7130["volter"];
         }
         var _loc2_:_SafeCls_5982 = _roomEvents.sessionDataManager.getFloorItemData(_SafeStr_6545.stuffTypeId);
         if(_loc2_ == null)
         {
            return _SafeStr_7130["volter"];
         }
         var _loc1_:String = _loc2_.className;
         if(_loc1_ == "wf_ltdproto_act_toggle_state")
         {
            return _SafeStr_7130.getValue("volter_yellow");
         }
         if(_loc1_ == "wf_proto_trg_at_given_time")
         {
            return _SafeStr_7130.getValue("volter_blue");
         }
         if(_loc1_ == "wf_proto_cnd_trggrer_on_frn")
         {
            return _SafeStr_7130.getValue("volter_green");
         }
         return _SafeStr_7130["volter"];
      }
      
      private function getCacheKey(param1:_SafeCls_6174, param2:_SafeCls_1978) : String
      {
         return param1.getKey() + "-" + _SafeStr_7873.name + "-" + param1.getElementByCode(param2.code).code;
      }
      
      private function loadFromCache(param1:_SafeCls_6174, param2:_SafeCls_1978) : Boolean
      {
         var _loc4_:String = getCacheKey(param1,param2);
         if(_loc4_ in _configurationCache)
         {
            var _loc3_:WiredConfigurationCache = _configurationCache[_loc4_];
            _frame = null.frame;
            _headerPreset = null.headerPreset;
            _selectorOptionsPreset = null.selectorOptionsPreset;
            _furniPicksSectionPreset = null.furniPicksSectionPreset;
            _delayPreset = null.delayPreset;
            _advancedSettingsWrapperPreset = null.advancedSettingsWrapperPreset;
            _SafeStr_6934 = null.conditionQuantifierOptions;
            _SafeStr_6718 = null.inputSourcePresets;
            _footerPreset = null.footerPreset;
            return true;
         }
         return false;
      }
      
      private function storeInCache(param1:_SafeCls_6174, param2:_SafeCls_1978) : void
      {
         var _loc4_:String = getCacheKey(param1,param2);
         var _loc3_:WiredConfigurationCache = new WiredConfigurationCache(_frame,_headerPreset,_selectorOptionsPreset,_furniPicksSectionPreset,_delayPreset,_advancedSettingsWrapperPreset,_SafeStr_6934,_SafeStr_6718,_footerPreset);
         _configurationCache[_loc4_] = _loc3_;
      }
      
      private function createWindow() : Boolean
      {
         if(this._frame != null)
         {
            return false;
         }
         var _loc2_:_SafeCls_6174 = resolveHolder();
         if(_loc2_ == null || _SafeStr_6545 == null || _SafeStr_6577 == null)
         {
            return false;
         }
         if(useCache && loadFromCache(_loc2_,_SafeStr_6545))
         {
            showFrame();
            return true;
         }
         _SafeStr_8722 = null;
         _SafeStr_8910 = null;
         var _loc1_:WiredUIBuilder = new WiredUIBuilder(_roomEvents,close,_loc2_.getKey(),_SafeStr_6577.code,isResizeEnabled);
         createHeader(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         createInputs(_SafeStr_6545,_loc2_,_SafeStr_6577,false,_loc1_);
         createSelectorOptions(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         createFurniPicks(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         createDelaySection(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         createAdvancedSections(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         createFooter(_SafeStr_6545,_loc2_,_SafeStr_6577,_loc1_);
         _loc1_.build(_SafeStr_6577.widthModifier);
         _frame = _loc1_.frame;
         _SafeStr_6577.onInit(_SafeStr_8722,_SafeStr_8910,_roomEvents);
         showFrame();
         if(useCache)
         {
            storeInCache(_loc2_,_SafeStr_6545);
         }
         return true;
      }
      
      private function showFrame() : void
      {
         var _loc1_:_SafeCls_6080 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.addChild(_frame.window);
         }
         _frame.window.center();
         _frame.window.activate();
      }
      
      private function hideFrame() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_frame != null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_frame.window);
            }
         }
      }
      
      private function createHeader(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         var _loc6_:int = 0;
         if(param3.hasStateSnapshot)
         {
            _loc6_ = 1;
         }
         var _loc5_:_SafeCls_6157 = param3 as _SafeCls_6157;
         if(_roomEvents.wiredMenu.isEnabled && _loc5_ != null)
         {
            _loc6_ = 2;
         }
         _headerPreset = _SafeStr_6665.createHeaderPreset(getElementName(_SafeStr_6545.stuffTypeId),param2,_loc6_,applySnapshot,viewVariableInMenu);
         param4.addElements(_headerPreset);
      }
      
      private function createInputs(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:Boolean, param5:WiredUIBuilder) : void
      {
         var _loc6_:int = param4 ? param3.advancedInputMode : param3.inputMode;
         if(_loc6_ == DefaultElement.INPUTS_TYPE_LEGACY_UI)
         {
            var _loc7_:LegacyInputWrapperPreset = _SafeStr_6665.createLegacyInputWrapperPreset(param2.getKey(),param3.code,param4);
            param5.addElements(null);
            if(param4)
            {
               _SafeStr_8910 = null.window as _SafeCls_5986;
            }
            else
            {
               _SafeStr_8722 = null.window as _SafeCls_5986;
            }
         }
         else if(_loc6_ == DefaultElement.INPUTS_TYPE_UI_BUILDER)
         {
            param3.setRoomEvents(_roomEvents);
            if(param4)
            {
               param3.buildAdvancedInputs(_SafeStr_6665,_SafeStr_7873,param5);
            }
            else
            {
               param3.buildInputs(_SafeStr_6665,_SafeStr_7873,param5);
            }
         }
      }
      
      private function createSelectorOptions(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         var _loc6_:SelectorDefinition = param1 as SelectorDefinition;
         var _loc5_:* = _loc6_ != null;
         if(!_loc5_)
         {
            return;
         }
         _selectorOptionsPreset = _SafeStr_6665.createCheckboxGroup([new CheckboxOptionParam("${wiredfurni.params.selector_option.0}"),new CheckboxOptionParam("${wiredfurni.params.selector_option.1}")]);
         var _loc7_:SectionPreset = _SafeStr_6665.createSection("${wiredfurni.params.selector_options_selector}",_selectorOptionsPreset);
         param4.addElements(_loc7_);
      }
      
      private function createFurniPicks(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         if(!isStuffSelectionMode() || hidePickFurniInstructions)
         {
            return;
         }
         _furniPicksSectionPreset = _SafeStr_6665.createSection("${wiredfurni.pickfurnis.caption}",_SafeStr_6665.createText("${wiredfurni.pickfurnis.desc}",TextParam.DEFAULT));
         param4.addElements(_furniPicksSectionPreset);
      }
      
      private function createDelaySection(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         var _loc6_:_SafeCls_2025 = param1 as _SafeCls_2025;
         var _loc5_:ActionType = param3 as ActionType;
         if(_loc6_ == null || _loc5_ == null || !_loc5_.allowDelaying)
         {
            return;
         }
         _delayPreset = _SafeStr_6665.createSliderSection("wiredfurni.params.delay","seconds",SliderSection.CONVERTER_PULSES,0,20,1,false);
         param4.addElements(_delayPreset);
      }
      
      private function getQuantifierKey(param1:_SafeCls_1979) : String
      {
         var _loc2_:int = param1.quantifierType;
         var _loc4_:String = _loc2_ == _SafeCls_6250._SafeStr_10181 ? "furni" : (_loc2_ == _SafeCls_6250._SafeStr_10207 ? "users" : (_loc2_ == _SafeCls_6250._SafeStr_10213 ? "variables" : ""));
         _loc4_ = _loc4_ + (param1.isInvert ? ".neg." : ".");
         return "wiredfurni.params.quantifier." + _loc4_;
      }
      
      private function createAdvancedSections(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         var _loc7_:* = null;
         var _loc9_:WiredUIBuilderMock = null;
         var _loc8_:InputSourcesConf = param1.inputSourcesConf;
         var _loc5_:* = _loc8_.amountFurniSelections > 0;
         var _loc16_:* = _loc8_.amountUserSelections > 0;
         var _loc14_:_SafeCls_1979 = param1 as _SafeCls_1979;
         var _loc11_:Boolean = _loc14_ != null && _loc14_.quantifierType != _SafeCls_6250._SafeStr_10149;
         var _loc6_:* = param3.advancedInputMode != DefaultElement.INPUTS_TYPE_NONE;
         var _loc15_:Boolean = param1.advancedMode && (_loc5_ || _loc16_ || _loc11_ || _loc6_);
         if(!_loc15_)
         {
            return;
         }
         var _loc10_:Array = [];
         if(_loc11_)
         {
            var _loc17_:String = getQuantifierKey(_loc14_);
            _SafeStr_6934 = _SafeStr_6665.createRadioGroup([new RadioButtonParam(0,"${" + null + 0 + "}"),new RadioButtonParam(1,"${" + null + 1 + "}")]);
            var _loc13_:SectionPreset = _SafeStr_6665.createSection("${wiredfurni.params.quantifier_selection}",_SafeStr_6934);
            _loc10_.push(null);
         }
         createAdvancedInputSources(param1,param2,param3);
         for each(_loc7_ in _SafeStr_6718)
         {
            _loc10_.push(_loc7_);
         }
         if(_loc6_)
         {
            _loc9_ = new WiredUIBuilderMock(_roomEvents);
            createInputs(param1,param2,param3,true,_loc9_);
            for each(_loc7_ in _loc9_.buildingElements)
            {
               _loc10_.push(_loc7_);
            }
         }
         var _loc12_:Boolean = param3.advancedAlwaysVisible();
         _advancedSettingsWrapperPreset = _SafeStr_6665.createAdvancedSettingsWrapperPreset(_loc10_,_loc12_);
         param4.addElements(_advancedSettingsWrapperPreset);
      }
      
      private function createAdvancedInputSources(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156) : void
      {
         var _loc5_:InputSourcesConf = param1.inputSourcesConf;
         _SafeStr_6718 = new Vector.<InputSourceSection>();
         var _loc7_:Array = param3.mergedSelections();
         var _loc4_:Array = [];
         var _loc6_:Array = [];
         for each(var _loc8_ in _loc7_)
         {
            _loc4_.push(_loc8_[0]);
            _loc6_.push(_loc8_[1]);
         }
         var _loc9_:int = 0;
         while(0 < _loc5_.amountFurniSelections)
         {
            if(_loc4_.indexOf(0) == -1)
            {
               var _loc11_:String = "${" + param3.furniSelectionTitle(0) + "}";
               var _loc10_:InputSourceSection = _SafeStr_6665.createInputSourceSection(null,WiredInputSourcePicker._SafeStr_6632,0,null,false,param1.inputSourcesConf.isDualFurniPickingMode());
               _SafeStr_6718.push(null);
            }
            _loc9_++;
         }
         _loc9_ = 0;
         while(0 < _loc5_.amountUserSelections)
         {
            if(_loc6_.indexOf(0) == -1)
            {
               _loc11_ = "${" + param3.userSelectionTitle(0) + "}";
               _loc10_ = _SafeStr_6665.createInputSourceSection(null,WiredInputSourcePicker.USER_SOURCE,0);
               _SafeStr_6718.push(null);
            }
            _loc9_++;
         }
         _loc9_ = 0;
         while(0 < _loc7_.length)
         {
            _loc11_ = "${" + param3.mergedSelectionTitle(0) + "}";
            _loc10_ = _SafeStr_6665.createInputSourceSection(null,WiredInputSourcePicker.MERGED_SOURCE,0,param3.mergedSourceOptions(0),param3.hasCustomTypePicker(0),param1.inputSourcesConf.isDualFurniPickingMode());
            _SafeStr_6718.push(null);
            _loc9_++;
         }
      }
      
      private function createFooter(param1:_SafeCls_1978, param2:_SafeCls_6174, param3:_SafeCls_6156, param4:WiredUIBuilder) : void
      {
         _footerPreset = _SafeStr_6665.createFooterPreset(save,close);
         param4.addElements(_footerPreset);
      }
      
      private function fixQuantifierNames() : void
      {
         var _loc1_:_SafeCls_1979 = null;
         var _loc2_:String = null;
         if(_SafeStr_6934 != null)
         {
            _loc1_ = _SafeStr_6545 as _SafeCls_1979;
            if(_loc1_ == null)
            {
               return;
            }
            _loc2_ = getQuantifierKey(_loc1_);
            _SafeStr_6934._SafeStr_2484(0).text = "${" + _loc2_ + 0 + "}";
            _SafeStr_6934._SafeStr_2484(1).text = "${" + _loc2_ + 1 + "}";
         }
      }
      
      private function onEditStartUpdateCommonUI() : void
      {
         _headerPreset.updateName(getElementName(_SafeStr_6545.stuffTypeId));
         var _loc1_:SelectorDefinition = _SafeStr_6545 as SelectorDefinition;
         if(_selectorOptionsPreset != null && _loc1_ != null)
         {
            _selectorOptionsPreset._SafeStr_2484(0).selected = _loc1_.isFilter;
            _selectorOptionsPreset._SafeStr_2484(1).selected = _loc1_.isInvert;
         }
         onStuffsChanged();
         var _loc3_:_SafeCls_2025 = _SafeStr_6545 as _SafeCls_2025;
         if(_delayPreset != null && _loc3_ != null)
         {
            _delayPreset.value = _loc3_.delayInPulses;
         }
         var _loc2_:Boolean = _SafeStr_6545.advancedMode && (isUsingAdvancedSettings || _SafeStr_6577.advancedAlwaysVisible());
         if(_advancedSettingsWrapperPreset != null)
         {
            _advancedSettingsWrapperPreset.expanded = _loc2_;
         }
         var _loc5_:_SafeCls_1979 = _SafeStr_6545 as _SafeCls_1979;
         if(_loc5_ != null && _loc5_.quantifierType != _SafeCls_6250._SafeStr_10149 && _SafeStr_6934 != null)
         {
            _SafeStr_6934.selected = _loc5_.quantifierCode;
            fixQuantifierNames();
         }
         if(_SafeStr_6718 != null)
         {
            for each(var _loc4_ in _SafeStr_6718)
            {
               _loc4_.refresh(_SafeStr_6545,_SafeStr_6577);
               if(_loc4_.baseSourceType == WiredInputSourcePicker.MERGED_SOURCE)
               {
                  _loc4_.sourceType = _SafeStr_6577.getMergedType(_loc4_.id);
               }
            }
         }
         _footerPreset.saveButtonDisabled = !_roomEvents.wiredMenu.hasWritePermission;
         _frame.refreshForNewTriggerable();
      }
      
      private function get activeStuffsDictionary() : Dictionary
      {
         if(!_SafeStr_7833 || _SafeStr_7397 == 1)
         {
            return _stuffs1;
         }
         return _stuffs2;
      }
      
      private function get activeStuffsArray() : Array
      {
         if(!_SafeStr_7833 || _SafeStr_7397 == 1)
         {
            return getStuffIds();
         }
         return getStuffIds2();
      }
      
      public function set activeFurniPicks(param1:int) : void
      {
         _SafeStr_7397 = param1;
         if(_SafeStr_6718 != null)
         {
            for each(var _loc2_ in _SafeStr_6718)
            {
               _loc2_.activeFurniPicksChanged();
            }
         }
      }
      
      public function get activeFurniPicks() : int
      {
         return _SafeStr_7397;
      }
      
      private function hideFurniHighlights() : void
      {
         _SafeStr_7196.hideAll(_stuffs1,true,1);
         _SafeStr_7196.hideAll(_stuffs2,true,2);
      }
      
      public function close() : void
      {
         if(_SafeStr_6545 != null)
         {
            _SafeStr_7196.unhighlightActiveWired(_SafeStr_6545.id);
            _SafeStr_6577.onEditEnd();
            _SafeStr_6545 = null;
            _SafeStr_6577 = null;
         }
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         if(_frame)
         {
            savePosition();
            hideFrame();
            _headerPreset = null;
            _selectorOptionsPreset = null;
            _furniPicksSectionPreset = null;
            _delayPreset = null;
            _footerPreset = null;
            _SafeStr_6934 = null;
            _advancedSettingsWrapperPreset = null;
            _SafeStr_6718 = null;
            if(!useCache)
            {
               _frame.dispose();
            }
            _frame = null;
         }
         if(_variablesCallback != null)
         {
            _roomEvents.variablesSynchronizer.removeListener(_variablesCallback);
            _variablesCallback = null;
         }
      }
      
      private function synchronizeTriggerable(param1:_SafeCls_1978) : Boolean
      {
         var synchronizer:WiredVariablesSynchronizer;
         var updated:_SafeCls_1978 = param1;
         var variablesList:AllVariablesInRoom = updated.wiredContext.roomVariablesList;
         if(variablesList != null && variablesList.needsSynchronize)
         {
            synchronizer = _roomEvents.variablesSynchronizer;
            if(_variablesCallback != null)
            {
               synchronizer.removeListener(_variablesCallback);
            }
            _variablesCallback = function(param1:Vector.<WiredVariable>):void
            {
               _variablesCallback = null;
               updated.wiredContext.roomVariablesList.synchronize(param1);
               prepareForUpdate(updated);
            };
            synchronizer.getAllVariables(_variablesCallback,true,variablesList.hash);
            return true;
         }
         return false;
      }
      
      private function savePosition() : void
      {
         if(_frame == null)
         {
            return;
         }
         _SafeStr_9354 = _frame.window.x;
         _SafeStr_10081 = _frame.window.y;
      }
      
      private function restorePositionAndActivate() : void
      {
         if(_frame == null)
         {
            return;
         }
         if(_SafeStr_9354 == -2147483648)
         {
            _frame.window.center();
         }
         else
         {
            _frame.window.x = _SafeStr_9354;
            _frame.window.y = _SafeStr_10081;
         }
         _frame.window.activate();
      }
      
      public function prepareForUpdate(param1:_SafeCls_1978) : void
      {
         var _loc3_:_SafeCls_6174 = null;
         var _loc5_:_SafeCls_6156 = null;
         if(_frame != null && _SafeStr_6577 != null && _frame.isCopyingIntoMode)
         {
            _loc3_ = resolveHolderFor(param1);
            _loc5_ = _loc3_.getElementByCode(param1.code);
            if(_loc5_ == _SafeStr_6577)
            {
               update(2,param1.id);
            }
            else
            {
               _roomEvents.notifications.addItem("${notification.wired.pasted_into_fail}","wired");
            }
            return;
         }
         if(synchronizeTriggerable(param1))
         {
            return;
         }
         if(_frame)
         {
            close();
         }
         _SafeStr_6545 = param1;
         _SafeStr_7873 = determineActiveWiredStyle();
         _SafeStr_7833 = param1.inputSourcesConf.isDualFurniPickingMode();
         _SafeStr_7397 = 1;
         _SafeStr_6577 = resolveHolder().getElementByCode(_SafeStr_6545.code);
         if(!createWindow())
         {
            _SafeStr_6545 = null;
            _SafeStr_6577 = null;
            return;
         }
         _SafeCls_48.log("Received: " + _SafeStr_6545 + ", " + param1.code);
         _SafeStr_7196.highlightActiveWired(_SafeStr_6545.id);
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         for each(var _loc2_ in _SafeStr_6545.stuffIds)
         {
            _stuffs1[_loc2_] = true;
         }
         for each(var _loc4_ in _SafeStr_6545.stuffIds2)
         {
            _stuffs2[_loc4_] = true;
         }
         _SafeStr_6577.onEditStart(_SafeStr_6545);
         if(_SafeStr_7833)
         {
            _SafeStr_7196.showAll(_stuffs1,true,1);
            _SafeStr_7196.showAll(_stuffs2,true,2);
         }
         else
         {
            _SafeStr_7196.showAll(_stuffs1,false,0);
         }
         onEditStartUpdateCommonUI();
         _SafeStr_6577.onEditInitialized();
         restorePositionAndActivate();
      }
      
      public function get isUsingAdvancedSettings() : Boolean
      {
         return _SafeStr_6545 && (_SafeStr_6545.usingCustomInputSources || _SafeStr_6577.usingCustomAdvancedSettings);
      }
      
      public function stuffRemoved(param1:int) : void
      {
         if(_frame == null || _SafeStr_6545 == null)
         {
            return;
         }
         if(_SafeStr_6545.id == param1)
         {
            close();
            return;
         }
         if(_stuffs1[param1])
         {
            delete _stuffs1[param1];
            var _loc2_:Boolean = true;
         }
         if(_stuffs2[param1])
         {
            delete _stuffs2[param1];
            _loc2_ = true;
         }
      }
      
      public function clearStuffPicks() : void
      {
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         onStuffsChanged();
      }
      
      public function resetToDefault() : void
      {
         var _loc2_:int = 0;
         savePosition();
         _SafeStr_6545.intParams = _SafeStr_6545.defaultIntParams.concat();
         _SafeStr_6545.stringParam = "";
         var _loc5_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6545.variableIds)
         {
            _loc5_.push(0);
            _loc2_ += 1;
         }
         _SafeStr_6545.variableIds = _loc5_;
         _SafeStr_6545.stuffIds = [];
         _SafeStr_6545.stuffIds2 = [];
         _SafeStr_6545.furniSourceTypes = _SafeStr_6545.inputSourcesConf.defaultFurniSources.concat();
         _SafeStr_6545.userSourceTypes = _SafeStr_6545.inputSourcesConf.defaultUserSources.concat();
         var _loc3_:_SafeCls_2025 = _SafeStr_6545 as _SafeCls_2025;
         var _loc1_:_SafeCls_1979 = _SafeStr_6545 as _SafeCls_1979;
         var _loc4_:SelectorDefinition = _SafeStr_6545 as SelectorDefinition;
         if(_loc3_ != null)
         {
            _loc3_.delayInPulses = 0;
         }
         if(_loc1_ != null)
         {
            _loc1_.quantifierCode = 0;
         }
         if(_loc4_ != null)
         {
            _loc4_.isFilter = false;
            _loc4_.isInvert = false;
         }
         prepareForUpdate(_SafeStr_6545);
         restorePositionAndActivate();
      }
      
      public function createClipboardCopy() : void
      {
         var _loc1_:_SafeCls_6174 = resolveHolder();
         if(_loc1_ == null)
         {
            return;
         }
         var _loc3_:String = _loc1_.getKey() + "-" + _SafeStr_6577.code;
         var _loc2_:ClipboardWiredEntry = new ClipboardWiredEntry(_SafeStr_6577.readIntParamsFromForm(),_SafeStr_6577.readStringParamFromForm(),_SafeStr_6577.readVariableIdsFromForm(),getStuffIds(),getStuffIds2(),_SafeStr_6545.furniSourceTypes.concat(),_SafeStr_6545.userSourceTypes.concat());
         if(_SafeStr_6545 is _SafeCls_2025)
         {
            _loc2_.delayInPulses = getActionDelay();
         }
         if(_SafeStr_6545 is _SafeCls_1979)
         {
            _loc2_.quantifierCode = resolveQuantifier();
         }
         if(_SafeStr_6545 is SelectorDefinition)
         {
            _loc2_.isFilter = isSelectorFilter();
            _loc2_.isInvert = isSelectorInvert();
         }
         _SafeStr_8759[_loc3_] = _loc2_;
         _frame.updateButtonDisabledStates();
         _roomEvents.notifications.addItem("${notification.wired.copied}","wired");
      }
      
      public function pasteFromClipboard() : void
      {
         var _loc3_:_SafeCls_6174 = resolveHolder();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc6_:String = _loc3_.getKey() + "-" + _SafeStr_6577.code;
         var _loc5_:ClipboardWiredEntry = _SafeStr_8759[_loc6_];
         if(_loc5_ == null)
         {
            return;
         }
         savePosition();
         _SafeStr_6545.intParams = _loc5_.intParams.concat();
         _SafeStr_6545.stringParam = _loc5_.stringParam.concat();
         _SafeStr_6545.variableIds = _loc5_.variableIds.concat();
         _SafeStr_6545.stuffIds = _loc5_.stuffIds.concat();
         _SafeStr_6545.stuffIds2 = _loc5_.stuffIds2.concat();
         _SafeStr_6545.furniSourceTypes = _loc5_.furniSourceTypes.concat();
         _SafeStr_6545.userSourceTypes = _loc5_.userSourceTypes.concat();
         var _loc2_:_SafeCls_2025 = _SafeStr_6545 as _SafeCls_2025;
         var _loc1_:_SafeCls_1979 = _SafeStr_6545 as _SafeCls_1979;
         var _loc4_:SelectorDefinition = _SafeStr_6545 as SelectorDefinition;
         if(_loc2_ != null)
         {
            _loc2_.delayInPulses = _loc5_.delayInPulses;
         }
         if(_loc1_ != null)
         {
            _loc1_.quantifierCode = _loc5_.quantifierCode;
         }
         if(_loc4_ != null)
         {
            _loc4_.isFilter = _loc5_.isFilter;
            _loc4_.isInvert = _loc5_.isInvert;
         }
         prepareForUpdate(_SafeStr_6545);
         restorePositionAndActivate();
      }
      
      public function hasCurrentElementInClipboard() : Boolean
      {
         var _loc1_:String = resolveHolder().getKey() + "-" + _SafeStr_6577.code;
         return _loc1_ in _SafeStr_8759;
      }
      
      private function onStuffsChanged() : void
      {
         if(_SafeStr_6545 == null || _frame == null)
         {
            return;
         }
         var _loc3_:int = int(this.getStuffIds().length);
         var _loc1_:int = _SafeStr_6545.furniLimit;
         _roomEvents.localization.registerParameter("wiredfurni.pickfurnis.caption","count","" + _loc3_);
         _roomEvents.localization.registerParameter("wiredfurni.pickfurnis.caption","limit","" + _loc1_);
         if(_SafeStr_6718 != null)
         {
            for each(var _loc2_ in _SafeStr_6718)
            {
               _loc2_.refresh(_SafeStr_6545,_SafeStr_6577);
            }
         }
         _frame.updateButtonDisabledStates();
      }
      
      private function save() : void
      {
         var _loc1_:Object = null;
         if(_SafeStr_6545 == null || _frame == null)
         {
            return;
         }
         if(_SafeStr_6545 as SelectorDefinition != null && isSelectorInvert() && !isSelectorFilter())
         {
            _roomEvents.windowManager.confirm("${wiredfurni.danger.1.change.confirm.title}","${wiredfurni.danger.1.change.confirm.body}",0,confirmCallback);
         }
         else if(!isOwner(_SafeStr_6545.id) && !_SafeStr_9781)
         {
            _roomEvents.windowManager.confirm("${wiredfurni.nonowner.change.confirm.title}","${wiredfurni.nonowner.change.confirm.body}",0,confirmCallback);
         }
         else
         {
            _loc1_ = _SafeStr_6577.requireConfirmation;
            if(_loc1_ != null)
            {
               _roomEvents.windowManager.confirm(_loc1_.title,_loc1_.body,0,confirmCallback);
            }
            else
            {
               update();
            }
         }
      }
      
      private function isSelectorFilter() : Boolean
      {
         return _selectorOptionsPreset != null && _selectorOptionsPreset._SafeStr_2484(0).selected;
      }
      
      private function isSelectorInvert() : Boolean
      {
         return _selectorOptionsPreset != null && _selectorOptionsPreset._SafeStr_2484(1).selected;
      }
      
      private function confirmCallback(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_9781 = true;
            update();
         }
      }
      
      public function onSaveFailure() : void
      {
         _SafeStr_7718 = 0;
      }
      
      public function onSaveSuccess() : void
      {
         if(_SafeStr_7718 == 0)
         {
            close();
         }
         else if(_SafeStr_7718 == 1)
         {
            _roomEvents.notifications.addItem("${notification.wired.saved}","wired");
         }
         else if(_SafeStr_7718 == 2)
         {
            _roomEvents.notifications.addItem("${notification.wired.pasted_into}","wired");
         }
         _SafeStr_7718 = 0;
      }
      
      public function update(param1:int = 0, param2:int = -1) : void
      {
         var _loc3_:String = _SafeStr_6577.validate();
         if(_loc3_ != null)
         {
            _roomEvents.windowManager.alert("Update failed",_loc3_,0,null);
            return;
         }
         _SafeStr_7718 = param1;
         if(param2 == -1)
         {
            param2 = _SafeStr_6545.id;
         }
         if(_SafeStr_6545 as _SafeCls_2024 != null)
         {
            _roomEvents.send(new _SafeCls_325(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_6545 as _SafeCls_2025 != null)
         {
            _roomEvents.send(new _SafeCls_605(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),getActionDelay(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_6545 as _SafeCls_1979 != null)
         {
            _roomEvents.send(new _SafeCls_1302(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveQuantifier(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_6545 as _SafeCls_2073 != null)
         {
            _roomEvents.send(new _SafeCls_503(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_6545 as SelectorDefinition != null)
         {
            _roomEvents.send(new UpdateSelectorMessageComposer(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFilterField(),resolveInverseField(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_6545 as _SafeCls_2061 != null)
         {
            _roomEvents.send(new _SafeCls_1199(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
      }
      
      public function getActionDelay() : int
      {
         if(_delayPreset == null)
         {
            return 0;
         }
         return _delayPreset.value;
      }
      
      private function applySnapshot() : void
      {
         _roomEvents.send(new _SafeCls_770(_SafeStr_6545.id));
      }
      
      private function viewVariableInMenu() : void
      {
         var _loc1_:_SafeCls_6157 = _SafeStr_6577 as _SafeCls_6157;
         if(_loc1_ == null || _loc1_.initialVariableName.length == 0)
         {
            return;
         }
         _roomEvents.context.createLinkEvent("wiredmenu/open/variable_overview/" + _loc1_.initialVariableName);
      }
      
      private function resolveIntParams() : Array
      {
         return _SafeStr_6577.readIntParamsFromForm();
      }
      
      private function resolveVariableIds() : Array
      {
         return _SafeStr_6577.readVariableIdsFromForm();
      }
      
      private function resolveStringParam() : String
      {
         return _SafeStr_6577.readStringParamFromForm();
      }
      
      private function resolveFurniSources() : Array
      {
         return _SafeStr_6545.furniSourceTypes;
      }
      
      private function resolveUserSources() : Array
      {
         return _SafeStr_6545.userSourceTypes;
      }
      
      public function getStuffIds() : Array
      {
         var _loc2_:Array = [];
         for(var _loc1_ in _stuffs1)
         {
            _loc2_.push(int(_loc1_));
         }
         return _loc2_;
      }
      
      public function getStuffIds2() : Array
      {
         var _loc1_:Array = [];
         for(var _loc2_ in _stuffs2)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      public function resolveQuantifier() : int
      {
         if(_SafeStr_6934 == null)
         {
            return 0;
         }
         return _SafeStr_6934.selected;
      }
      
      public function resolveFilterField() : Boolean
      {
         return isSelectorFilter();
      }
      
      public function resolveInverseField() : Boolean
      {
         return isSelectorInvert();
      }
      
      private function getElementName(param1:int) : String
      {
         var _loc2_:_SafeCls_5982 = _roomEvents.sessionDataManager.getFloorItemData(param1);
         if(_loc2_ == null)
         {
            _SafeCls_48.log("COULD NOT FIND FURNIDATA FOR " + param1);
            return "NAME: " + param1;
         }
         return _loc2_.localizedName;
      }
      
      private function isOwner(param1:int) : Boolean
      {
         var _loc4_:IRoomObject = _roomEvents.roomEngine.getRoomObject(_roomEvents.roomId,param1,10);
         if(_loc4_ == null)
         {
            return false;
         }
         var _loc3_:IRoomObjectModel = _loc4_.getModel();
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Number = Number(_loc4_.getModel().getNumber("furniture_owner_id"));
         return _loc2_ == _roomEvents.sessionDataManager.userId;
      }
      
      public function onGuildMemberships(param1:_SafeCls_766) : void
      {
         if(_SafeStr_6577 != null)
         {
            _SafeStr_6577.onGuildMemberships(param1);
         }
      }
      
      public function updateSourceContainer(param1:int, param2:int) : void
      {
         if(_SafeStr_6718 != null)
         {
            for each(var _loc3_ in _SafeStr_6718)
            {
               if(_loc3_.baseSourceType == param1 && _loc3_.id == param2)
               {
                  _loc3_.refresh(_SafeStr_6545,_SafeStr_6577);
               }
            }
         }
      }
      
      public function setMergedSourceType(param1:int, param2:int) : void
      {
         if(_SafeStr_6718 != null)
         {
            for each(var _loc3_ in _SafeStr_6718)
            {
               if(_loc3_.id == param1 && _loc3_.baseSourceType == WiredInputSourcePicker.MERGED_SOURCE)
               {
                  _loc3_.sourceType = param2;
               }
            }
         }
      }
      
      public function get wiredStyle() : WiredStyle
      {
         return _SafeStr_7873;
      }
      
      public function get presetManager() : PresetManager
      {
         return _SafeStr_6665;
      }
      
      private function get isResizeEnabled() : Boolean
      {
         return false;
      }
      
      private function get useCache() : Boolean
      {
         return true;
      }
      
      public function clearCache() : void
      {
         close();
         for each(var _loc1_ in _configurationCache)
         {
            _loc1_.frame.dispose();
         }
         _configurationCache = new Dictionary();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_325 = "_-LY"
 * @identifier _SafeCls_503 = "_-K7"
 * @identifier _SafeCls_605 = "_-ic"
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_770 = "_-81s"
 * @identifier _SafeCls_1199 = "_-Nm"
 * @identifier _SafeCls_1302 = "_-J28"
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_1979 = "_-ZM"
 * @identifier _SafeCls_2024 = "_-XE"
 * @identifier _SafeCls_2025 = "_-I1b"
 * @identifier _SafeCls_2061 = "_-U1i"
 * @identifier _SafeCls_2073 = "_-5j"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6157 = "_-Sy"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6250 = "_-gV"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_6545 = "_-Fc"
 * @identifier _SafeStr_6577 = "_-S1Q"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_6718 = "_-61W"
 * @identifier _SafeStr_6934 = "_-I5"
 * @identifier _SafeStr_7130 = "_-N2o"
 * @identifier _SafeStr_7196 = "_-uG"
 * @identifier _SafeStr_7397 = "_-Li"
 * @identifier _SafeStr_7718 = "_-xY"
 * @identifier _SafeStr_7833 = "_-I2R"
 * @identifier _SafeStr_7873 = "_-mD"
 * @identifier _SafeStr_8722 = "_-Vl"
 * @identifier _SafeStr_8759 = "_-u14"
 * @identifier _SafeStr_8910 = "_-yp"
 * @identifier _SafeStr_9354 = "_-22x"
 * @identifier _SafeStr_9566 = "_-F2X"
 * @identifier _SafeStr_9768 = "_-21p"
 * @identifier _SafeStr_9781 = "_-nh"
 * @identifier _SafeStr_9970 = "_-S1"
 * @identifier _SafeStr_9989 = "_-82A"
 * @identifier _SafeStr_10008 = "_-NT"
 * @identifier _SafeStr_10018 = "_-j2"
 * @identifier _SafeStr_10081 = "_-L1p"
 * @identifier _SafeStr_10149 = "_-3i"
 * @identifier _SafeStr_10181 = "_-V1Y"
 * @identifier _SafeStr_10207 = "_-z1v"
 * @identifier _SafeStr_10213 = "_-F2g"
 * @identifier _SafeStr_10437 = "_-315"
 */
