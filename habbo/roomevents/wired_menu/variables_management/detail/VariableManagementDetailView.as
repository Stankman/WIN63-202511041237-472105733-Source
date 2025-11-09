package com.sulake.habbo.roomevents.wired_menu.variables_management.detail
{
   import _SafePkg_1458.WiredUserPermanentVariablesList;
   import _SafePkg_1458.WiredVariableStorageParameter;
   import _SafePkg_304._SafeCls_435;
   import _SafePkg_304._SafeCls_303;
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2089.VariableList;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection.VariableValueTableObject;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.utils.LoadingIcon;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   
   public class VariableManagementDetailView implements _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      public static var VARIABLES_COLUMN_VARIABLE:String = "variable";
      
      public static var VARIABLES_COLUMN_VALUE:String = "value";
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2452:VariableManagementDetailController;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _loadingIcon:LoadingIcon;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_6949:TableView;
      
      private var _SafeStr_7643:NewVariablePicker;
      
      private var _SafeStr_7259:PermanentVariableHolderPreviewer;
      
      public function VariableManagementDetailView(param1:VariableManagementDetailController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("variables_management_detail_xml").content),1) as _SafeCls_6138;
         _loadingIcon = new LoadingIcon();
         _SafeStr_6949 = new TableView(param2,variableValuesTableContainer);
         _SafeStr_7259 = new PermanentVariableHolderPreviewer(previewWindow,_SafeStr_2452.roomEvents.wiredMenu);
         createVariableValuesTable();
         createCreateVariableBubble();
         refreshButton.addEventListener("WME_CLICK",onRefreshClick);
         closeButton.addEventListener("WME_CLICK",onClose);
         deleteVariableButton.addEventListener("WME_CLICK",onDeleteVariableClicked);
         addVariableButton.addEventListener("WME_CLICK",onAddVariableClicked);
         createVariableButton.addEventListener("WME_CLICK",onCreateVariableClicked);
         _window.procedure = windowProcedure;
         hide();
      }
      
      private function onRefreshClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         _SafeStr_2452.send(new _SafeCls_435(_loc2_.entityType,_loc2_.entityId));
         _loadingIcon.setVisible(loadingIconWindow,true);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(!isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
               _window.center();
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      private function createVariableValuesTable() : void
      {
         var _loc1_:Array = [new TableColumn(VARIABLES_COLUMN_VARIABLE,_SafeStr_2452.localizationManager.getLocalization("wiredmenu.inspection.variables.variable"),0.65,"left"),new TableColumn(VARIABLES_COLUMN_VALUE,_SafeStr_2452.localizationManager.getLocalization("wiredmenu.inspection.variables.value"),0.35,"right")];
         _SafeStr_6949.initialize(Vector.<TableColumn>(_loc1_));
         _SafeStr_6949.onCellEditCallback = onCellEdit;
         _SafeStr_6949.onRowSelectedCallback = onRowSelected;
      }
      
      private function createCreateVariableBubble() : void
      {
         var _loc1_:HabboUserDefinedRoomEvents = _SafeStr_2452.roomEvents;
         var _loc3_:PresetManager = _loc1_.wiredCtrl.presetManager;
         var _loc2_:_SafeCls_5986 = _loc3_.createLayout("search_tree_dropdown") as _SafeCls_5986;
         variablePickerContainer.addChild(_loc2_);
         _SafeStr_7643 = new NewVariablePicker(_SafeStr_2452.roomEvents,_loc2_,variableFilter,onChangeCreateVariable);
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
         var _loc2_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         return param1.canCreateAndDelete && (_loc2_ == null || !(param1.variableId in _loc2_.variableIds)) && param1.isPersisted;
      }
      
      private function onCellEdit(param1:ITableObject, param2:String, param3:String) : void
      {
         if(param2 != VARIABLES_COLUMN_VALUE)
         {
            return;
         }
         var _loc6_:VariableValueTableObject = param1 as VariableValueTableObject;
         var _loc5_:WiredVariable = _loc6_.variable;
         if(!hasWritePermission || !_loc5_.hasValue || !_loc5_.canWriteValue)
         {
            return;
         }
         var _loc4_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         var _loc7_:int = Util.getIntFromString(param3,-2147483648,true);
         if(_loc7_ != -2147483648)
         {
            _SafeStr_2452.send(new _SafeCls_303(_loc4_.entityType,_loc4_.entityId,_loc5_.variableId,_loc7_,0));
            _loadingIcon.setVisible(loadingIconWindow,true);
         }
      }
      
      private function get hasWritePermission() : Boolean
      {
         return _SafeStr_2452.roomEvents.wiredMenu.hasWritePermission;
      }
      
      private function onAddVariableClicked(param1:WindowMouseEvent) : void
      {
         if(createVariableBubble.visible)
         {
            createVariableBubble.visible = false;
         }
         else
         {
            _SafeStr_2452.roomEvents.variablesSynchronizer.getAllVariables(initializeCreateVariableBubble,true);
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
         _SafeStr_7643.init(new VariableList(_loc3_),"",WiredInputSourcePicker.USER_SOURCE);
         Util.disableSection(createVariableButton,true);
         createVariableBubble.visible = true;
      }
      
      private function onDeleteVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2452.data == null)
         {
            return;
         }
         var _loc4_:VariableValueTableObject = _SafeStr_6949.selected as VariableValueTableObject;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:WiredVariable = _loc4_.variable;
         if(!hasWritePermission || !_loc3_.canCreateAndDelete)
         {
            return;
         }
         var _loc2_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         _SafeStr_2452.send(new _SafeCls_303(_loc2_.entityType,_loc2_.entityId,_loc3_.variableId,0,2));
         _loadingIcon.setVisible(loadingIconWindow,true);
      }
      
      private function onCreateVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2452.data == null)
         {
            return;
         }
         var _loc3_:WiredVariable = _SafeStr_7643.selected;
         _SafeStr_7643.finalize();
         var _loc4_:int = 0;
         if(_loc3_.hasValue)
         {
            _loc4_ = int(valueInput.text);
         }
         var _loc2_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         _SafeStr_2452.send(new _SafeCls_303(_loc2_.entityType,_loc2_.entityId,_loc3_.variableId,_loc4_,1));
         _loadingIcon.setVisible(loadingIconWindow,true);
         createVariableBubble.visible = false;
         valueInput.text = "0";
      }
      
      private function onRowSelected(param1:VariableValueTableObject) : void
      {
         updateButtonsUI();
      }
      
      private function updateButtonsUI() : void
      {
         var _loc3_:VariableValueTableObject = null;
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = false;
         if(hasWritePermission)
         {
            _loc3_ = _SafeStr_6949.selected as VariableValueTableObject;
            if(_loc3_ != null && _loc3_.variable != null && _loc3_.variable.canCreateAndDelete)
            {
               _loc2_ = true;
            }
            _loc1_ = true;
         }
         Util.disableSection(deleteVariableButton,!_loc2_);
         Util.disableSection(addVariableButton,!_loc1_);
      }
      
      public function displayNewData() : void
      {
         var _loc1_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         if(_loc1_ == null)
         {
            return;
         }
         updateTableviewUI();
         updatePreviewUI();
         updateInfoBoxUI();
         updateButtonsUI();
         _loadingIcon.setVisible(loadingIconWindow,false);
         _SafeStr_6949.scrollToTop();
         _window.activate();
      }
      
      private function updatePreviewUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         if(_loc1_ == null)
         {
            _SafeStr_7259.clearPreviewer();
            return;
         }
         if(_loc1_.entityType == 2)
         {
            _SafeStr_7259.setPetPreview(_loc1_.entityFigure);
         }
         else
         {
            _loc2_ = _loc1_.entityId;
            _SafeStr_7259.setUserPreview(_loc1_.entityFigure,_loc2_);
         }
      }
      
      private function updateInfoBoxUI() : void
      {
         var _loc1_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         if(_loc1_ == null)
         {
            infoBoxText.text = "";
            return;
         }
         if(_loc1_.entityType == 1)
         {
            infoBoxText.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("wiredmenu.variable_management_detail.info.user","","name",_loc1_.entityName,"id",_loc1_.entityId);
         }
         else if(_loc1_.entityType == 2)
         {
            infoBoxText.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("wiredmenu.variable_management_detail.info.pet","","name",_loc1_.entityName,"id",_loc1_.entityId,"owner_name",_loc1_.ownerName,"owner_id",_loc1_.ownerId);
         }
         else if(_loc1_.entityType == 4)
         {
            infoBoxText.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("wiredmenu.variable_management_detail.info.bot","","name",_loc1_.entityName,"id",_loc1_.entityId,"owner_name",_loc1_.ownerName,"owner_id",_loc1_.ownerId);
         }
      }
      
      public function updateTableviewUI() : void
      {
         var _loc6_:WiredVariable = null;
         var _loc5_:Boolean = false;
         var _loc4_:WiredUserPermanentVariablesList = _SafeStr_2452.data;
         var _loc2_:Array = [];
         var _loc1_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc7_ in _loc4_.variableStorage)
         {
            _loc6_ = _SafeStr_2452.variablesById[_loc7_.variableId];
            if(_loc6_ != null)
            {
               _loc2_.push(_loc6_);
               _loc1_.add(_loc6_.variableId,_loc7_.value);
            }
         }
         Util.sortVariables(_loc2_);
         var _loc3_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(_loc6_ in _loc2_)
         {
            if(!_loc6_.isInvisible)
            {
               _loc5_ = hasWritePermission && _loc6_.hasValue && _loc6_.canWriteValue;
               _loc3_.push(new VariableValueTableObject(_loc6_,_loc1_.getValue(_loc6_.variableId),_loc5_,false,_SafeStr_2452.roomEvents));
            }
         }
         _SafeStr_6949.setObjects(_loc3_);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_7643.dispose();
         _SafeStr_7643 = null;
         _loadingIcon.dispose();
         _loadingIcon = null;
         _SafeStr_6949.dispose();
         _SafeStr_6949 = null;
         _window.dispose();
         _window = null;
         _SafeStr_2452 = null;
         _windowManager = null;
         _SafeStr_7259.dispose();
         _SafeStr_7259 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get refreshButton() : _SafeCls_5973
      {
         return _window.findChildByName("refresh_btn") as _SafeCls_5973;
      }
      
      private function get loadingIconWindow() : IIconWindow
      {
         return _window.findChildByName("searching_icon") as IIconWindow;
      }
      
      private function get previewWindow() : _SafeCls_5986
      {
         return _window.findChildByName("info_box") as _SafeCls_5986;
      }
      
      private function get infoBoxText() : ITextFieldWindow
      {
         return _window.findChildByName("info_box_text") as ITextFieldWindow;
      }
      
      private function get variableValuesTableContainer() : _SafeCls_5986
      {
         return _window.findChildByName("variable_values_table_container") as _SafeCls_5986;
      }
      
      private function get deleteVariableButton() : _SafeCls_5973
      {
         return _window.findChildByName("delete_var_btn") as _SafeCls_5973;
      }
      
      private function get addVariableButton() : _SafeCls_5973
      {
         return _window.findChildByName("add_var_btn") as _SafeCls_5973;
      }
      
      private function get createVariableBubble() : _SafeCls_6225
      {
         return _window.findChildByName("create_var_bubble") as _SafeCls_6225;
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
      
      private function get valueSettingContainer() : _SafeCls_5986
      {
         return createVariableBubble.findChildByName("value_setting") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_303 = "_-LO"
 * @identifier _SafeCls_435 = "_-716"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafePkg_304 = "_-A2k"
 * @identifier _SafePkg_1458 = "_-31P"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6949 = "_-91s"
 * @identifier _SafeStr_7259 = "_-P1O"
 * @identifier _SafeStr_7643 = "_-Ty"
 */
