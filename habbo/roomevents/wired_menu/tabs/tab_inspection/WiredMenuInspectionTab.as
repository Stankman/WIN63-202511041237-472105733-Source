package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2089.VariableList;
   import _SafePkg_218.WiredObjectInspectionData;
   import _SafePkg_218._SafeCls_597;
   import _SafePkg_218._SafeCls_1072;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_650;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_950;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_1568;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.common.VariableTypePicker;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview.VariableHoldersHighlighter;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class WiredMenuInspectionTab extends WiredMenuDefaultTab implements _SafeCls_75
   {
      
      private static var POLL_VARIABLES_MS:uint = 500;
      
      private static var STATE_NOTHING:int = 0;
      
      private static var STATE_FETCHING_HOLDING_VARIABLES:int = 1;
      
      private static var STATE_AWAITING_VARIABLES:int = 2;
      
      private static var STATE_DISPLAYING:int = 3;
      
      public static var VARIABLES_COLUMN_VARIABLE:String = "variable";
      
      public static var VARIABLES_COLUMN_VALUE:String = "value";
      
      private var _SafeStr_6949:TableView;
      
      private var _SafeStr_6833:VariableTypePicker;
      
      private var _SafeStr_7259:VariableHolderPreviewer;
      
      private var _SafeStr_2288:int = STATE_NOTHING;
      
      private var _SafeStr_9932:int = 0;
      
      private var _SafeStr_7684:Dictionary = new Dictionary();
      
      private var _SafeStr_2158:WiredObjectInspectionData = null;
      
      private var _SafeStr_10027:int = -1;
      
      private var _SafeStr_9536:int = 0;
      
      private var _highlightingForFurni:int = -1;
      
      private var _highlighter:VariableHoldersHighlighter;
      
      private var _SafeStr_8394:int = -1;
      
      private var _SafeStr_7643:NewVariablePicker;
      
      public function WiredMenuInspectionTab(param1:WiredMenuController, param2:_SafeCls_5986)
      {
         super(param1,param2);
         _highlighter = new VariableHoldersHighlighter(param1.roomEvents);
         _SafeStr_6949 = new TableView(param1.windowManager,variableValuesTableContainer);
         _SafeStr_6833 = new VariableTypePicker(typePickerContainer,onSelectVariableType);
         _SafeStr_7259 = new VariableHolderPreviewer(previewContainer,param1);
         createVariableValuesTable();
         createCreateVariableBubble();
         updateTableUI();
         updatePreviewUI();
         addMessageEvent(new _SafeCls_597(onWiredVariablesForObject));
         addMessageEvent(new _SafeCls_1072(onWiredMenuError));
         highlightWiredButton.addEventListener("WME_CLICK",onHighlightWiredsClicked);
         deleteVariableButton.addEventListener("WME_CLICK",onDeleteVariableClicked);
         addVariableButton.addEventListener("WME_CLICK",onAddVariableClicked);
         createVariableButton.addEventListener("WME_CLICK",onCreateVariableClicked);
         param2.procedure = windowProcedure;
      }
      
      private function createVariableValuesTable() : void
      {
         var _loc1_:Array = [new TableColumn(VARIABLES_COLUMN_VARIABLE,loc("wiredmenu.inspection.variables.variable"),0.65,"left"),new TableColumn(VARIABLES_COLUMN_VALUE,loc("wiredmenu.inspection.variables.value"),0.35,"right")];
         _SafeStr_6949.initialize(Vector.<TableColumn>(_loc1_));
         _SafeStr_6949.onCellEditCallback = onCellEdit;
         _SafeStr_6949.onRowSelectedCallback = onRowSelected;
      }
      
      private function createCreateVariableBubble() : void
      {
         var _loc1_:HabboUserDefinedRoomEvents = controller.roomEvents;
         var _loc3_:PresetManager = _loc1_.wiredCtrl.presetManager;
         var _loc2_:_SafeCls_5986 = _loc3_.createLayout("search_tree_dropdown") as _SafeCls_5986;
         variablePickerContainer.addChild(_loc2_);
         _SafeStr_7643 = new NewVariablePicker(controller.roomEvents,_loc2_,variableFilter,onChangeCreateVariable);
         _SafeStr_7643.width = variablePickerContainer.width;
         createVariableBubble.visible = false;
      }
      
      private function onChangeCreateVariable(param1:WiredVariable) : void
      {
         Util.disableSection(valueSettingContainer,param1 != null && !param1.hasValue);
         Util.disableSection(createVariableButton,param1 == null);
      }
      
      private function variableFilter(param1:WiredVariable) : Boolean
      {
         return param1.canCreateAndDelete && (_SafeStr_2158 == null || !_SafeStr_2158.variableValues.hasKey(param1.variableId));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         maybePollNewVariables(false);
      }
      
      private function maybePollNewVariables(param1:Boolean = true) : void
      {
         if(_SafeStr_2288 == STATE_DISPLAYING)
         {
            if(!param1)
            {
               _SafeStr_2288 = STATE_FETCHING_HOLDING_VARIABLES;
               updateLoadingState();
            }
            requestVariablesForObject(_SafeStr_2158.type,getObjectIdForType());
         }
      }
      
      private function getObjectIdForType() : int
      {
         if(_SafeStr_2158.type == WiredInputSourcePicker.USER_SOURCE)
         {
            return _SafeStr_2158.userIndex;
         }
         if(_SafeStr_2158.type == WiredInputSourcePicker._SafeStr_6632)
         {
            return _SafeStr_2158.objectId;
         }
         return 0;
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_2288 == STATE_NOTHING || _SafeStr_2288 == STATE_DISPLAYING;
      }
      
      private function clearDataAndState() : void
      {
         _SafeStr_2288 = STATE_NOTHING;
         var _loc1_:WiredObjectInspectionData = _SafeStr_2158;
         _SafeStr_2158 = null;
         onDataChanged(_loc1_,null);
         updateTableUI();
      }
      
      private function onCellEdit(param1:ITableObject, param2:String, param3:String) : void
      {
         if(param2 != VARIABLES_COLUMN_VALUE)
         {
            return;
         }
         var _loc5_:VariableValueTableObject = param1 as VariableValueTableObject;
         var _loc4_:WiredVariable = _loc5_.variable;
         if(!controller.hasWritePermission || !_loc4_.hasValue || !_loc4_.canWriteValue)
         {
            return;
         }
         var _loc6_:int = Util.getIntFromString(param3,-2147483648,true);
         if(_loc6_ != -2147483648)
         {
            controller.send(new _SafeCls_950(_loc4_.variableTarget,getObjectIdForType(),_loc4_.variableId,_loc6_,0));
         }
      }
      
      private function onAddVariableClicked(param1:WindowMouseEvent) : void
      {
         if(createVariableBubble.visible)
         {
            createVariableBubble.visible = false;
         }
         else
         {
            controller.roomEvents.variablesSynchronizer.getAllVariables(initializeCreateVariableBubble,true);
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK" && Boolean(createVariableBubble.visible))
         {
            if(param2.name != "add_var_btn" && !createVariableBubble.windowIsChild(param2))
            {
               createVariableBubble.visible = false;
            }
         }
      }
      
      private function initializeCreateVariableBubble(param1:Vector.<WiredVariable>) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(_loc2_);
         }
         _SafeStr_7643.init(new VariableList(_loc3_),"",_SafeStr_6833.selectedType);
         Util.disableSection(createVariableButton,true);
         createVariableBubble.visible = true;
      }
      
      private function onDeleteVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2158 == null)
         {
            return;
         }
         var _loc3_:VariableValueTableObject = _SafeStr_6949.selected as VariableValueTableObject;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:WiredVariable = _loc3_.variable;
         if(!controller.hasWritePermission || !_loc2_.canCreateAndDelete)
         {
            return;
         }
         _SafeStr_8394 = _SafeStr_6949.getIndexOfObject(_loc3_);
         controller.send(new _SafeCls_950(_loc2_.variableTarget,getObjectIdForType(),_loc2_.variableId,0,2));
      }
      
      private function onCreateVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2158 == null)
         {
            return;
         }
         var _loc2_:WiredVariable = _SafeStr_7643.selected;
         _SafeStr_7643.finalize();
         var _loc3_:int = 0;
         if(_loc2_.hasValue)
         {
            _loc3_ = int(valueInput.text);
         }
         controller.send(new _SafeCls_950(_loc2_.variableTarget,getObjectIdForType(),_loc2_.variableId,_loc3_,1));
         createVariableBubble.visible = false;
         valueInput.text = "0";
      }
      
      private function onWiredVariablesForObject(param1:_SafeCls_597) : void
      {
         if(_SafeStr_2288 != STATE_FETCHING_HOLDING_VARIABLES && _SafeStr_2288 != STATE_DISPLAYING)
         {
            return;
         }
         var _loc3_:WiredObjectInspectionData = param1.getParser().data;
         if(_loc3_.type != _SafeStr_6833.selectedType)
         {
            return;
         }
         var _loc2_:WiredObjectInspectionData = _SafeStr_2158;
         _SafeStr_2158 = _loc3_;
         onDataChanged(_loc2_,_SafeStr_2158);
         _SafeStr_2288 = STATE_AWAITING_VARIABLES;
         if(!controller.variablesSynchronizer.getAllVariables(onAllVariables,!allVariablesAvailable))
         {
            updateLoadingState();
         }
      }
      
      private function onWiredMenuError(param1:_SafeCls_1072) : void
      {
         var _loc2_:_SafeCls_1568 = param1.getParser();
         if(_loc2_.errorCode == _SafeCls_1568._SafeStr_4189)
         {
            if(_SafeStr_2288 != STATE_DISPLAYING)
            {
               clearDataAndState();
               updatePreviewUI();
               updateLoadingState();
            }
         }
      }
      
      private function get allVariablesAvailable() : Boolean
      {
         for each(var _loc1_ in _SafeStr_2158.variableValues.getKeys())
         {
            if(!(_loc1_ in _SafeStr_7684))
            {
               return false;
            }
         }
         return true;
      }
      
      private function updatePreviewUI() : void
      {
         var _loc1_:* = _SafeStr_6833.selectedType == _SafeCls_6460.GLOBAL_SOURCE;
         Util.disableSection(pinContainer,_loc1_);
         var _loc2_:* = _SafeStr_6833.selectedType == WiredInputSourcePicker._SafeStr_6632;
         var _loc3_:* = _SafeStr_6833.selectedType == WiredInputSourcePicker.USER_SOURCE;
         Util.disableSection(highlightWiredButton,_SafeStr_2158 == null || _SafeStr_2158.type != WiredInputSourcePicker._SafeStr_6632 || _SafeStr_2158.configuredInWireds == null || _SafeStr_2158.configuredInWireds.length == 0);
         highlightWiredButton.visible = _loc2_;
         if(_loc1_)
         {
            _SafeStr_7259.setGlobalPlaceholder();
            return;
         }
         if(!_loc2_ && !_loc3_)
         {
            _SafeStr_7259.clearPreviewer();
            return;
         }
         if(_SafeStr_2288 == STATE_NOTHING)
         {
            if(_loc2_)
            {
               _SafeStr_7259.setFurniInstructions();
            }
            else if(_loc3_)
            {
               _SafeStr_7259.setUserInstructions();
            }
         }
         else if(_SafeStr_2288 == STATE_DISPLAYING)
         {
            if(_loc2_)
            {
               _SafeStr_7259.setFurniByObjectId(_SafeStr_2158.objectId);
            }
            else if(_loc3_)
            {
               _SafeStr_7259.setPreviewByUserIndex(_SafeStr_2158.userIndex);
            }
         }
      }
      
      private function onHighlightWiredsClicked(param1:WindowMouseEvent) : void
      {
         _highlighter.clear();
         if(_highlightingForFurni == -1 && _SafeStr_2158 != null && _SafeStr_2158.configuredInWireds != null && _SafeStr_2158.configuredInWireds.length > 0)
         {
            for each(var _loc2_ in _SafeStr_2158.configuredInWireds)
            {
               _highlighter.highlightObject(_loc2_,null);
            }
            _highlightingForFurni = _SafeStr_2158.objectId;
         }
         else
         {
            _highlightingForFurni = -1;
         }
      }
      
      private function onDataChanged(param1:WiredObjectInspectionData, param2:WiredObjectInspectionData) : void
      {
         if(param2 == null)
         {
            clearHighlights();
         }
         if(param2 != null && _highlightingForFurni != -1 && (param2.type != WiredInputSourcePicker._SafeStr_6632 || param2.objectId != _highlightingForFurni))
         {
            clearHighlights();
         }
         if(param1 == null || param2 == null || param1.type != param2.type || param1.objectId != param2.objectId || param1.userIndex != param2.userIndex)
         {
            createVariableBubble.visible = false;
         }
      }
      
      private function clearHighlights() : void
      {
         _highlighter.clear();
         _highlightingForFurni = -1;
      }
      
      override public function stopViewing() : void
      {
         super.stopViewing();
         clearHighlights();
         createVariableBubble.visible = false;
      }
      
      private function updateTableUI() : void
      {
         var _loc4_:WiredVariable = null;
         var _loc5_:_SafeCls_58 = null;
         var _loc1_:Array = null;
         var _loc3_:Boolean = false;
         var _loc2_:* = undefined;
         if(_SafeStr_2288 == STATE_NOTHING)
         {
            _SafeStr_6949.clear();
            Util.disableSection(variableValuesTableContainer);
         }
         else if(_SafeStr_2288 == STATE_DISPLAYING)
         {
            if(!variableValuesTableContainer.isEnabled())
            {
               Util.disableSection(variableValuesTableContainer,false);
            }
            _loc5_ = _SafeStr_2158.variableValues;
            _loc1_ = [];
            for each(var _loc6_ in _loc5_.getKeys())
            {
               _loc4_ = _SafeStr_7684[_loc6_];
               if(_loc4_ != null)
               {
                  _loc1_.push(_loc4_);
               }
            }
            Util.sortVariables(_loc1_);
            _loc3_ = getObjectIdForType() == _SafeStr_9536 && _SafeStr_2158.type == _SafeStr_10027;
            _loc2_ = new Vector.<ITableObject>();
            for each(_loc4_ in _loc1_)
            {
               if(!_loc4_.isInvisible)
               {
                  _loc2_.push(new VariableValueTableObject(_loc4_,_loc5_.getValue(_loc4_.variableId),controller.hasWritePermission,_loc3_,controller.roomEvents));
               }
            }
            _SafeStr_6949.setObjects(_loc2_);
            _SafeStr_9536 = getObjectIdForType();
            _SafeStr_10027 = _SafeStr_2158.type;
         }
         updateButtonsUI();
      }
      
      private function updateButtonsUI() : void
      {
         var _loc3_:VariableValueTableObject = null;
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = false;
         if(controller.hasWritePermission)
         {
            _loc3_ = _SafeStr_6949.selected as VariableValueTableObject;
            if(_SafeStr_2158 != null && _SafeStr_2158.type != _SafeCls_6460.GLOBAL_SOURCE)
            {
               if(_loc3_ != null && _loc3_.variable != null && _loc3_.variable.canCreateAndDelete)
               {
                  _loc2_ = true;
               }
               _loc1_ = true;
            }
         }
         Util.disableSection(deleteVariableButton,!_loc2_);
         Util.disableSection(addVariableButton,!_loc1_);
      }
      
      private function onRowSelected(param1:VariableValueTableObject) : void
      {
         var _loc2_:VariableValueTableObject = null;
         updateButtonsUI();
         if(param1 == null && _SafeStr_8394 != -1)
         {
            _loc2_ = _SafeStr_6949.getObjectByIndex(_SafeStr_8394) as VariableValueTableObject;
            _SafeStr_6949.trySelect(_loc2_);
            _SafeStr_8394 = -1;
         }
      }
      
      private function onAllVariables(param1:Vector.<WiredVariable>) : void
      {
         _SafeStr_7684 = new Dictionary();
         for each(var _loc2_ in param1)
         {
            _SafeStr_7684[_loc2_.variableId] = _loc2_;
         }
         if(_SafeStr_2288 != STATE_AWAITING_VARIABLES)
         {
            return;
         }
         _SafeStr_2288 = STATE_DISPLAYING;
         updateTableUI();
         updateLoadingState();
         updatePreviewUI();
      }
      
      private function onSelectVariableType(param1:int) : void
      {
         clearDataAndState();
         initializeInterface();
         if(param1 == _SafeCls_6460.GLOBAL_SOURCE)
         {
            _SafeStr_2288 = STATE_FETCHING_HOLDING_VARIABLES;
            requestVariablesForObject(param1,0);
            updateLoadingState();
         }
         updatePreviewUI();
         updateButtonsUI();
      }
      
      private function requestVariablesForObject(param1:int, param2:int) : void
      {
         _SafeStr_9932 = getTimer();
         controller.send(new _SafeCls_650(param1,param2));
      }
      
      public function inspectFurni(param1:int, param2:Boolean = false) : void
      {
         if(!isViewing)
         {
            return;
         }
         if(pinCheckbox.isSelected && _SafeStr_2288 == STATE_DISPLAYING && !param2)
         {
            return;
         }
         if(param2)
         {
            pinCheckbox.select();
         }
         var _loc3_:* = _SafeStr_6833.selectedType == WiredInputSourcePicker._SafeStr_6632;
         if(param2 && !_loc3_)
         {
            _SafeStr_6833.selectedType = WiredInputSourcePicker._SafeStr_6632;
            updatePreviewUI();
         }
         else if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_6833.selectedType == WiredInputSourcePicker._SafeStr_6632)
         {
            if(_SafeStr_2158 != null && _SafeStr_2158.type == WiredInputSourcePicker._SafeStr_6632 && _SafeStr_2158.objectId == param1)
            {
               return;
            }
            _SafeStr_2288 = STATE_FETCHING_HOLDING_VARIABLES;
            updateLoadingState();
            requestVariablesForObject(WiredInputSourcePicker._SafeStr_6632,param1);
         }
      }
      
      public function inspectUser(param1:int, param2:Boolean = false) : void
      {
         if(!isViewing)
         {
            return;
         }
         if(pinCheckbox.isSelected && _SafeStr_2288 == STATE_DISPLAYING && !param2)
         {
            return;
         }
         if(param2)
         {
            pinCheckbox.select();
         }
         var _loc3_:* = _SafeStr_6833.selectedType == WiredInputSourcePicker.USER_SOURCE;
         if(param2 && !_loc3_)
         {
            _SafeStr_6833.selectedType = WiredInputSourcePicker.USER_SOURCE;
            updatePreviewUI();
         }
         else if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_6833.selectedType == WiredInputSourcePicker.USER_SOURCE)
         {
            if(_SafeStr_2158 != null && _SafeStr_2158.type == WiredInputSourcePicker.USER_SOURCE && _SafeStr_2158.userIndex == param1)
            {
               return;
            }
            _SafeStr_2288 = STATE_FETCHING_HOLDING_VARIABLES;
            updateLoadingState();
            requestVariablesForObject(WiredInputSourcePicker.USER_SOURCE,param1);
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         controller.variablesSynchronizer.removeListener(onAllVariables);
         _SafeStr_6833.dispose();
         _SafeStr_6833 = null;
         _SafeStr_6949.dispose();
         _SafeStr_6949 = null;
         _SafeStr_2288 = STATE_NOTHING;
         _SafeStr_7684 = null;
         _SafeStr_2158 = null;
         _SafeStr_7259.dispose();
         _SafeStr_7259 = null;
         _highlighter.dispose();
         _highlighter = null;
         super.dispose();
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         _SafeStr_6833.update(param1);
         var _loc2_:int = getTimer();
         if(_SafeStr_9932 < _loc2_ - POLL_VARIABLES_MS && isDataReady())
         {
            maybePollNewVariables();
         }
         _highlighter.update(param1);
      }
      
      private function get variableValuesTableContainer() : _SafeCls_5986
      {
         return container.findChildByName("variable_values_table_container") as _SafeCls_5986;
      }
      
      private function get typePickerContainer() : _SafeCls_5986
      {
         return container.findChildByName("type_picker_container") as _SafeCls_5986;
      }
      
      private function get previewContainer() : _SafeCls_5986
      {
         return container.findChildByName("preview_container") as _SafeCls_5986;
      }
      
      private function get pinContainer() : _SafeCls_5986
      {
         return container.findChildByName("pin_option_container") as _SafeCls_5986;
      }
      
      private function get pinCheckbox() : _SafeCls_6016
      {
         return container.findChildByName("pin_checkbox") as _SafeCls_6016;
      }
      
      private function get highlightWiredButton() : _SafeCls_6112
      {
         return container.findChildByName("highlight_wired_btn") as _SafeCls_6112;
      }
      
      private function get deleteVariableButton() : _SafeCls_5973
      {
         return container.findChildByName("delete_var_btn") as _SafeCls_5973;
      }
      
      private function get addVariableButton() : _SafeCls_5973
      {
         return container.findChildByName("add_var_btn") as _SafeCls_5973;
      }
      
      private function get createVariableBubble() : _SafeCls_6225
      {
         return container.findChildByName("create_var_bubble") as _SafeCls_6225;
      }
      
      private function get variablePickerContainer() : _SafeCls_5986
      {
         return createVariableBubble.findChildByName("var_picker_container") as _SafeCls_5986;
      }
      
      private function get valueInputBorder() : _SafeCls_6057
      {
         return createVariableBubble.findChildByName("value_input_border") as _SafeCls_6057;
      }
      
      private function get valueInput() : ITextWindow
      {
         return createVariableBubble.findChildByName("value_input") as ITextWindow;
      }
      
      private function get createVariableButton() : _SafeCls_5973
      {
         return createVariableBubble.findChildByName("create_var_btn") as _SafeCls_5973;
      }
      
      private function get variableSettingContainer() : _SafeCls_5986
      {
         return createVariableBubble.findChildByName("variable_setting") as _SafeCls_5986;
      }
      
      private function get valueSettingContainer() : _SafeCls_5986
      {
         return createVariableBubble.findChildByName("value_setting") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_597 = "_-Zo"
 * @identifier _SafeCls_650 = "_-eK"
 * @identifier _SafeCls_950 = "_-o1v"
 * @identifier _SafeCls_1072 = "_-w"
 * @identifier _SafeCls_1568 = "_-ie"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_4189 = "_-A2v"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_6833 = "_-oS"
 * @identifier _SafeStr_6949 = "_-91s"
 * @identifier _SafeStr_7259 = "_-P1O"
 * @identifier _SafeStr_7643 = "_-Ty"
 * @identifier _SafeStr_7684 = "_-32m"
 * @identifier _SafeStr_8394 = "_-22a"
 * @identifier _SafeStr_9536 = "_-SU"
 * @identifier _SafeStr_9932 = "_-Cp"
 * @identifier _SafeStr_10027 = "_-3u"
 */
