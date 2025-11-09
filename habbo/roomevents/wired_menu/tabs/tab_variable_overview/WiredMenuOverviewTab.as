package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import _SafePkg_304._SafeCls_1093;
   import _SafePkg_2064.ObjectIdAndValuePair;
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2064._SafeCls_6443;
   import _SafePkg_218._SafeCls_1110;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_1250;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_1421;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.common.VariableTypePicker;
   import com.sulake.habbo.roomevents.wired_menu.variables_management.overview.VariableManagementConfig;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class WiredMenuOverviewTab extends WiredMenuDefaultTab implements _SafeCls_75
   {
      
      private static var POLL_MS:uint = 500;
      
      private static var MAX_HIGHLIGHTS:uint = 1000;
      
      private static var MAX_HIGHLIGHTS_WITH_VALUE:uint = 400;
      
      private static var MAX_TEXT_CONNECTIONS:uint = 400;
      
      public static var LIST_COLUMN_NAME:String = "variable";
      
      public static var PROPERTIES_COLUMN_PROPERTY:String = "property";
      
      public static var PROPERTIES_COLUMN_VALUE:String = "value";
      
      public static var _SafeStr_10117:String = "value";
      
      public static var _SafeStr_9919:String = "text";
      
      private var _SafeStr_6855:TableView;
      
      private var _SafeStr_7831:TableView;
      
      private var _SafeStr_7727:TableView;
      
      private var _SafeStr_6833:VariableTypePicker;
      
      private var _highlighter:VariableHoldersHighlighter;
      
      private var _highlightEnabled:Boolean;
      
      private var _SafeStr_9932:int = 0;
      
      private var _SafeStr_9661:int = 0;
      
      private var _SafeStr_7667:Vector.<WiredVariable>;
      
      private var _SafeStr_8629:String = null;
      
      private var _SafeStr_9056:WiredVariable = null;
      
      public function WiredMenuOverviewTab(param1:WiredMenuController, param2:_SafeCls_5986)
      {
         super(param1,param2);
         _highlighter = new VariableHoldersHighlighter(param1.roomEvents);
         _SafeStr_6855 = new TableView(param1.windowManager,variableListContainer);
         _SafeStr_7831 = new TableView(param1.windowManager,propertiesTableContainer);
         _SafeStr_7727 = new TableView(param1.windowManager,textsTableContainer);
         _SafeStr_6833 = new VariableTypePicker(typePickerContainer,onSelectVariableType);
         createVariableList();
         createPropertiesTable();
         createTextTable();
         addMessageEvent(new _SafeCls_1110(onAllVariableHolders));
         highlightHoldersButton.addEventListener("WME_CLICK",onHighlightClick);
         manageButton.addEventListener("WME_CLICK",onManageClick);
      }
      
      private function createVariableList() : void
      {
         var _loc1_:Array = [new TableColumn(LIST_COLUMN_NAME,"",1,"left")];
         _SafeStr_6855.initialize(Vector.<TableColumn>(_loc1_),false);
         _SafeStr_6855.onRowSelectedCallback = onSelectVariable;
      }
      
      private function createPropertiesTable() : void
      {
         var _loc1_:Array = [new TableColumn(PROPERTIES_COLUMN_PROPERTY,loc("wiredmenu.variable_overview.properties.column.property"),0.52,"left"),new TableColumn(PROPERTIES_COLUMN_VALUE,loc("wiredmenu.variable_overview.properties.column.value"),0.48,"left")];
         _SafeStr_7831.initialize(Vector.<TableColumn>(_loc1_));
      }
      
      private function createTextTable() : void
      {
         var _loc1_:Array = [new TableColumn(_SafeStr_10117,loc("wiredmenu.variable_overview.text.column.value"),0.2,"left"),new TableColumn(_SafeStr_9919,loc("wiredmenu.variable_overview.text.column.text"),0.8,"right")];
         _SafeStr_7727.initialize(Vector.<TableColumn>(_loc1_));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         clearData();
         updateLoadingState();
         requestData();
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_7667 != null;
      }
      
      private function clearData() : void
      {
         _SafeStr_7667 = null;
      }
      
      private function requestData() : void
      {
         _SafeStr_9932 = getTimer();
         controller.variablesSynchronizer.getAllVariables(onAllVariables);
      }
      
      private function requestHolders() : void
      {
         _SafeStr_9661 = getTimer();
         controller.send(new _SafeCls_1250(selectedVariableId));
      }
      
      private function onAllVariables(param1:Vector.<WiredVariable>) : void
      {
         _SafeStr_7667 = param1;
         if(isLoading)
         {
            updateLoadingState();
         }
         else
         {
            initializeInterface();
         }
      }
      
      private function onAllVariableHolders(param1:_SafeCls_1110) : void
      {
         var _loc9_:int = 0;
         var _loc8_:Number = NaN;
         if(!_highlightEnabled || !isViewing)
         {
            return;
         }
         var _loc2_:_SafeCls_1421 = param1.getParser();
         var _loc4_:Vector.<ObjectIdAndValuePair> = _loc2_.variableInfoAndHolders.holders;
         var _loc6_:WiredVariable = _loc2_.variableInfoAndHolders.variable;
         if(_loc6_.variableId != selectedVariableId)
         {
            return;
         }
         if(!_loc6_.hasValue && _loc4_.length > MAX_HIGHLIGHTS || _loc6_.hasValue && _loc4_.length > MAX_HIGHLIGHTS_WITH_VALUE)
         {
            controller.roomEvents.notifications.addItem(loc("wiredmenu.variable_overview.highlight.error.too_many"),"info","icon_wired_notification_png");
            stopHighlight();
            return;
         }
         var _loc5_:Dictionary = new Dictionary();
         var _loc3_:Dictionary = new Dictionary();
         for each(var _loc7_ in _loc4_)
         {
            _loc9_ = _loc7_.objectId;
            _loc8_ = _loc6_.hasValue ? _loc7_.value : NaN;
            if(_loc6_.variableTarget == WiredInputSourcePicker._SafeStr_6632)
            {
               _highlighter.highlightObject(_loc9_,Util.variableValueWithString(_loc6_,_loc8_));
               _loc5_[_loc9_] = true;
            }
            else if(_loc6_.variableTarget == WiredInputSourcePicker.USER_SOURCE)
            {
               _highlighter.highlightUser(_loc9_,Util.variableValueWithString(_loc6_,_loc8_));
               _loc3_[_loc9_] = true;
            }
         }
         _highlighter.removeRemovedHolders(_loc5_,_loc3_);
      }
      
      private function get selectedVariableId() : String
      {
         var _loc1_:WiredVariable = selectedVariable;
         return _loc1_?.variableId;
      }
      
      private function get selectedVariable() : WiredVariable
      {
         if(_SafeStr_6855.selected == null)
         {
            return null;
         }
         return VariableTableObject(_SafeStr_6855.selected).variable;
      }
      
      override protected function initializeInterface() : void
      {
         if(_SafeStr_8629 != null)
         {
            findFocusVariable(_SafeStr_8629);
            _SafeStr_8629 = null;
         }
         updateVariableListUI();
         updatePropertiesTableUI();
         updateTextTableUI();
         updateButtonsUI();
      }
      
      private function updateVariableListUI() : void
      {
         var _loc5_:ITableObject = null;
         var _loc1_:ITableObject = _SafeStr_6855.selected;
         var _loc3_:Vector.<ITableObject> = new Vector.<ITableObject>();
         var _loc2_:* = null;
         for each(var _loc4_ in _SafeStr_7667)
         {
            if(!_loc4_.isInvisible)
            {
               if(_loc4_.variableTarget == _SafeStr_6833.selectedType)
               {
                  _loc5_ = new VariableTableObject(_loc4_,controller.roomEvents);
                  if(_loc4_ == _SafeStr_9056)
                  {
                     _loc2_ = _loc5_;
                  }
                  _loc3_.push(_loc5_);
               }
            }
         }
         _SafeStr_6855.setObjects(_loc3_);
         if(_loc2_ != null)
         {
            _SafeStr_6855.trySelect(_loc2_);
         }
         else if(_loc1_ == null && _loc3_.length > 0)
         {
            _SafeStr_6855.trySelect(_loc3_[0]);
         }
         else if(_loc1_ != null)
         {
            if(_SafeStr_6855.selected == null)
            {
               _SafeStr_6855.trySelect(_loc3_[0]);
            }
         }
         _SafeStr_9056 = null;
      }
      
      private function updateButtonsUI() : void
      {
         Util.disableSection(highlightHoldersButton,!canHighlightCurrentVariable);
         Util.disableSection(manageButton,!canManageCurrentVariable);
      }
      
      private function onSelectVariable(param1:VariableTableObject) : void
      {
         _SafeStr_7727.resetScrollingNextUpdate();
         updatePropertiesTableUI();
         updateTextTableUI();
         if(_highlightEnabled)
         {
            _highlighter.clear();
            if(canHighlightCurrentVariable)
            {
               requestHolders();
            }
         }
         updateButtonsUI();
      }
      
      private function get canHighlightCurrentVariable() : Boolean
      {
         var _loc1_:WiredVariable = getSelectedVariable();
         return _loc1_ != null && _loc1_.variableType != _SafeCls_6443.INTERNAL && (_loc1_.variableTarget == WiredInputSourcePicker.USER_SOURCE || _loc1_.variableTarget == WiredInputSourcePicker._SafeStr_6632);
      }
      
      private function get canManageCurrentVariable() : Boolean
      {
         var _loc1_:WiredVariable = getSelectedVariable();
         return _loc1_ != null && _loc1_.variableTarget == WiredInputSourcePicker.USER_SOURCE && _loc1_.isPersisted;
      }
      
      private function onHighlightClick(param1:WindowMouseEvent) : void
      {
         if(_highlightEnabled)
         {
            stopHighlight();
         }
         else
         {
            startHighlight();
         }
      }
      
      private function onManageClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:WiredVariable = getSelectedVariable();
         if(!canManageCurrentVariable)
         {
            return;
         }
         controller.send(new _SafeCls_1093(_loc2_.variableId,1,VariableManagementConfig.PAGE_SIZE,0,-1));
      }
      
      private function startHighlight() : void
      {
         _highlightEnabled = true;
         highlightHoldersButton.caption = loc("wiredmenu.variable_overview.unhighlight_holders");
         requestHolders();
      }
      
      private function stopHighlight() : void
      {
         _highlightEnabled = false;
         highlightHoldersButton.caption = loc("wiredmenu.variable_overview.highlight_holders");
         _highlighter.clear();
      }
      
      private function onSelectVariableType(param1:int) : void
      {
         _SafeStr_6855.resetScrollingNextUpdate();
         initializeInterface();
      }
      
      private function updatePropertiesTableUI() : void
      {
         var _loc2_:WiredVariable = getSelectedVariable();
         if(_loc2_ == null)
         {
            _SafeStr_7831.clear();
            return;
         }
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         _loc1_.push(new PropertyTableObject("name",_loc2_.variableName,localization,true));
         _loc1_.push(new PropertyTableObject("type",getTypeString(_loc2_),localization));
         _loc1_.push(new PropertyTableObject("target",getTargetString(_loc2_),localization));
         _loc1_.push(new PropertyTableObject("availability",getAvailabilityString(_loc2_),localization));
         _loc1_.push(new PropertyTableObject("has_value",_loc2_.hasValue,localization));
         _loc1_.push(new PropertyTableObject("can_write_to",_loc2_.canWriteValue,localization));
         _loc1_.push(new PropertyTableObject("can_create_delete",_loc2_.canCreateAndDelete,localization));
         _loc1_.push(new PropertyTableObject("can_intercept",_loc2_.canInterceptChanges,localization));
         _loc1_.push(new PropertyTableObject("is_always_available",_loc2_.alwaysAvailable,localization));
         _loc1_.push(new PropertyTableObject("can_read_creation_time",_loc2_.canReadCreationTime,localization));
         _loc1_.push(new PropertyTableObject("can_read_last_update_time",_loc2_.canReadLastUpdateTime,localization));
         _loc1_.push(new PropertyTableObject("is_text_connected",_loc2_.hasTextConnector,localization));
         _SafeStr_7831.setObjects(_loc1_);
      }
      
      private function getTypeString(param1:WiredVariable) : String
      {
         return loc("wiredfurni.params.variables.idtype." + param1.variableType);
      }
      
      private function getTargetString(param1:WiredVariable) : String
      {
         switch(param1.variableTarget)
         {
            case WiredInputSourcePicker._SafeStr_6632:
               return loc("wiredfurni.params.sourcetype.furni");
            case WiredInputSourcePicker.USER_SOURCE:
               return loc("wiredfurni.params.sourcetype.users");
            case _SafeCls_6460.GLOBAL_SOURCE:
               return loc("wiredfurni.params.sourcetype.global");
            case _SafeCls_6460.CONTEXT_SOURCE:
               return loc("wiredfurni.params.sourcetype.context");
            default:
               return "";
         }
      }
      
      private function getAvailabilityString(param1:WiredVariable) : String
      {
         return localization.getLocalization("wiredfurni.params.variables.availability." + param1.availabilityType,loc("wiredfurni.params.variables.availability.misc"));
      }
      
      private function updateTextTableUI() : void
      {
         var _loc4_:String = null;
         var _loc6_:WiredVariable = getSelectedVariable();
         var _loc3_:Boolean = _loc6_ == null || !_loc6_.hasTextConnector;
         if(_loc3_)
         {
            _SafeStr_7727.clear();
            Util.disableSection(textsTableContainer);
            return;
         }
         if(!textsTableContainer.isEnabled())
         {
            Util.disableSection(textsTableContainer,false);
         }
         var _loc5_:_SafeCls_58 = _loc6_.textConnector;
         var _loc2_:Array = _loc5_.getKeys();
         _loc2_.sort(16);
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         if(_loc2_.length <= MAX_TEXT_CONNECTIONS)
         {
            for each(var _loc7_ in _loc2_)
            {
               _loc4_ = _loc5_.getValue(_loc7_);
               _loc1_.push(new TextTableObject(_loc7_,_loc4_));
            }
         }
         _SafeStr_7727.setObjects(_loc1_);
      }
      
      private function getSelectedVariable() : WiredVariable
      {
         var _loc1_:ITableObject = _SafeStr_6855.selected;
         if(_loc1_ == null)
         {
            return null;
         }
         return (_loc1_ as VariableTableObject).variable;
      }
      
      override public function stopViewing() : void
      {
         super.stopViewing();
         if(_highlightEnabled)
         {
            _highlighter.clear();
         }
      }
      
      public function jumpToVariableByName(param1:String) : void
      {
         if(isDataReady())
         {
            findFocusVariable(param1);
            initializeInterface();
         }
         else
         {
            _SafeStr_8629 = param1;
         }
      }
      
      private function findFocusVariable(param1:String) : void
      {
         var _loc2_:WiredVariable = getVariableByNameOrPrefix(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_6833.selectedType = _loc2_.variableTarget;
         _SafeStr_9056 = _loc2_;
      }
      
      private function getVariableByNameOrPrefix(param1:String) : WiredVariable
      {
         for each(var _loc3_ in _SafeStr_7667)
         {
            if(!_loc3_.isInvisible)
            {
               if(_loc3_.variableName == param1)
               {
                  return _loc3_;
               }
               if(_loc3_.variableName.indexOf(param1 + ".") == 0)
               {
                  var _loc2_:* = _loc3_;
               }
            }
         }
         return null;
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         _SafeStr_6833.update(param1);
         var _loc2_:int = getTimer();
         if(_SafeStr_9932 < _loc2_ - POLL_MS)
         {
            requestData();
         }
         if(canHighlightCurrentVariable && _highlightEnabled && _SafeStr_9661 < _loc2_ - POLL_MS)
         {
            requestHolders();
         }
         _highlighter.update(param1);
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
         _SafeStr_6855.dispose();
         _SafeStr_6855 = null;
         _SafeStr_7831.dispose();
         _SafeStr_7831 = null;
         _SafeStr_7727.dispose();
         _SafeStr_7727 = null;
         _SafeStr_7667 = null;
         _highlighter.dispose();
         _highlighter = null;
         super.dispose();
      }
      
      private function get variableListContainer() : _SafeCls_5986
      {
         return container.findChildByName("variable_list_container") as _SafeCls_5986;
      }
      
      private function get propertiesTableContainer() : _SafeCls_5986
      {
         return container.findChildByName("variable_properties_table_container") as _SafeCls_5986;
      }
      
      private function get textsTableContainer() : _SafeCls_5986
      {
         return container.findChildByName("variable_texts_table_container") as _SafeCls_5986;
      }
      
      private function get highlightHoldersButton() : _SafeCls_5973
      {
         return container.findChildByName("highlight_holders_button") as _SafeCls_5973;
      }
      
      private function get manageButton() : _SafeCls_5973
      {
         return container.findChildByName("manage_button") as _SafeCls_5973;
      }
      
      private function get typePickerContainer() : _SafeCls_5986
      {
         return container.findChildByName("type_picker_container") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_1093 = "_-C1l"
 * @identifier _SafeCls_1110 = "_-k1r"
 * @identifier _SafeCls_1250 = "_-EC"
 * @identifier _SafeCls_1421 = "_-s1V"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6443 = "_-Ug"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafePkg_304 = "_-A2k"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_6833 = "_-oS"
 * @identifier _SafeStr_6855 = "_-JC"
 * @identifier _SafeStr_7667 = "_-fa"
 * @identifier _SafeStr_7727 = "_-uj"
 * @identifier _SafeStr_7831 = "_-F2M"
 * @identifier _SafeStr_8629 = "_-c7"
 * @identifier _SafeStr_9056 = "_-J1J"
 * @identifier _SafeStr_9661 = "_-gJ"
 * @identifier _SafeStr_9919 = "_-818"
 * @identifier _SafeStr_9932 = "_-Cp"
 * @identifier _SafeStr_10117 = "_-r1b"
 */
