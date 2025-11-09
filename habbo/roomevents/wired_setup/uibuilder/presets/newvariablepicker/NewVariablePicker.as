package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2064._SafeCls_6443;
   import _SafePkg_2089._SafeCls_2125;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNodeListView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfigs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonView;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class NewVariablePicker implements _SafeCls_47
   {
      
      public static var UNSPECIFIED_TYPE:int = 2147483647;
      
      private var _disposed:Boolean = false;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7428:_SafeCls_5986;
      
      private var _SafeStr_8875:IRegionWindow;
      
      private var _isExpanded:Boolean = false;
      
      private var _SafeStr_8048:Function;
      
      private var _SafeStr_8399:Function;
      
      private var _SafeStr_10100:Boolean = true;
      
      private var _SafeStr_7667:_SafeCls_2125;
      
      private var _SafeStr_7777:Vector.<WiredVariable>;
      
      private var _selected:WiredVariable;
      
      private var _SafeStr_3682:int;
      
      private var _SafeStr_8176:Dictionary;
      
      private var _SafeStr_9550:String;
      
      private var _SafeStr_7322:Boolean;
      
      private var _SafeStr_6699:ExpandedVariablePickerView = null;
      
      public function NewVariablePicker(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_5986, param3:Function = null, param4:Function = null)
      {
         super();
         _roomEvents = param1;
         _container = param2;
         _SafeStr_8048 = param3;
         _SafeStr_8399 = param4;
         _SafeStr_8176 = new Dictionary();
         _SafeStr_8875 = _container.findChildByName("input_field_region") as IRegionWindow;
         _SafeStr_7428 = _container.findChildByName("expanded_view_wrapper") as _SafeCls_5986;
         _SafeStr_7428.desktop.addChild(_SafeStr_7428);
         _SafeStr_7428.visible = false;
         inputFieldRegion.addEventListener("WME_CLICK",onTextRegionClick);
         inputField.addEventListener("WME_CLICK",onTextRegionClick);
         cancelSearchButton.addEventListener("WME_CLICK",onCancelSearch);
         inputField.addEventListener("WE_CHANGE",onChangeQuery);
         inputField.addEventListener("WKE_KEY_UP",onKeyUp);
         inputPlaceholderText.visible = true;
         expandedWindowWrapper.setParamFlag(16,false);
         expandedWindowWrapper.addEventListener("WE_DEACTIVATED",onDeactivate);
         collapseView(true);
      }
      
      public function init(param1:_SafeCls_2125, param2:String, param3:int) : void
      {
         _SafeStr_7667 = param1;
         _SafeStr_3682 = param3;
         _SafeStr_9550 = param2;
         _SafeStr_7322 = false;
         _SafeStr_8176 = new Dictionary();
         _SafeStr_7777 = filteredAllVariables;
         select(findVariableById(param2),true);
         if(_SafeStr_6699 != null)
         {
            _SafeStr_6699.selectTab(_SafeStr_6699.tabById(determineInitialTab()));
         }
      }
      
      public function set variableTarget(param1:int) : void
      {
         if(param1 == _SafeStr_3682)
         {
            return;
         }
         collapseView();
         updateSelected();
         _SafeStr_3682 = param1;
         _SafeStr_7777 = filteredAllVariables;
         if(param1 in _SafeStr_8176)
         {
            select(_SafeStr_8176[param1]);
         }
         else
         {
            select(null);
         }
      }
      
      public function get variableTarget() : int
      {
         return _SafeStr_3682;
      }
      
      private function findVariableById(param1:String) : WiredVariable
      {
         for each(var _loc2_ in _SafeStr_7777)
         {
            if(_loc2_.variableId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get filteredVariables() : Vector.<WiredVariable>
      {
         return _SafeStr_7777;
      }
      
      public function filteredVariableById(param1:String) : WiredVariable
      {
         for each(var _loc2_ in _SafeStr_7777)
         {
            if(_loc2_.variableId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function get filteredAllVariables() : Vector.<WiredVariable>
      {
         if(_SafeStr_7667 == null || _SafeStr_7667.variables == null)
         {
            return new Vector.<WiredVariable>();
         }
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_7667.variables)
         {
            if((_SafeStr_8048 == null || _SafeStr_10100 || _SafeStr_8048(_loc2_)) && _loc2_.variableName != "" && (_loc2_.variableTarget == _SafeStr_3682 || _SafeStr_3682 == UNSPECIFIED_TYPE))
            {
               if(!(_loc2_.isInvisible && _SafeStr_9550 != _loc2_.variableId))
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      public function select(param1:WiredVariable, param2:Boolean = false) : void
      {
         collapseView();
         _SafeStr_8176[_SafeStr_3682] = param1;
         _selected = param1;
         inputField.text = param1?.variableName;
         updatePlaceholder();
         if(!param2 && _SafeStr_8399 != null)
         {
            _SafeStr_8399(param1);
         }
         _SafeStr_7322 = false;
      }
      
      public function get expandedView() : ExpandedVariablePickerView
      {
         return _SafeStr_6699;
      }
      
      private function updateSelected() : void
      {
         var _loc1_:WiredVariable = filteredVariableByDisplayName(inputField.text);
         if(_loc1_ != null && _selected != _loc1_)
         {
            select(_loc1_);
         }
         if(inputField.text == "" && _selected != null)
         {
            select(null);
         }
      }
      
      public function get selected() : WiredVariable
      {
         updateSelected();
         return _selected;
      }
      
      public function finalize() : void
      {
         updateSelected();
         if(_selected != null)
         {
            _roomEvents.variablePickerHelper.addToHistory(_selected);
         }
      }
      
      private function collapseView(param1:Boolean = false) : void
      {
         if(!_isExpanded && !param1)
         {
            return;
         }
         _isExpanded = false;
         collapsedView.visible = true;
         expandedWindowWrapper.visible = false;
         expandedWindowWrapper.deactivate();
         moveInputField(searchWrapperCollapsed);
         if(_SafeStr_6699 != null)
         {
            _SafeStr_6699.onHide();
         }
      }
      
      private function expandView() : void
      {
         if(_isExpanded)
         {
            return;
         }
         _isExpanded = true;
         collapsedView.visible = false;
         var _loc1_:Point = new Point();
         _container.getGlobalPosition(_loc1_);
         _loc1_.y -= searchWrapperExpanded.y;
         expandedWindowWrapper.setGlobalPosition(_loc1_);
         expandedWindowWrapper.visible = true;
         expandedWindowWrapper.activate();
         moveInputField(searchWrapperExpanded);
         inputField.focus();
         showExpand();
         _SafeStr_7322 = false;
      }
      
      private function showExpand() : void
      {
         if(_SafeStr_6699 != null)
         {
            _SafeStr_6699.onVisible();
            return;
         }
         _SafeStr_6699 = new ExpandedVariablePickerView(this,expandedWindowWrapper);
         _SafeStr_6699.selectTab(_SafeStr_6699.tabById(determineInitialTab()));
      }
      
      private function determineInitialTab() : int
      {
         if(_selected == null)
         {
            return TabButtonConfigs.USER_CREATED_TAB_ID;
         }
         if(_selected.variableType == _SafeCls_6443._SafeStr_10131)
         {
            return TabButtonConfigs._SafeStr_10123;
         }
         if(_selected.variableType == _SafeCls_6443.INTERNAL)
         {
            return TabButtonConfigs.INTERNAL_TAB_ID;
         }
         return TabButtonConfigs.USER_CREATED_TAB_ID;
      }
      
      private function moveInputField(param1:_SafeCls_5986) : void
      {
         _SafeCls_5986(inputFieldRegion.parent).removeChild(inputFieldRegion);
         param1.addChild(inputFieldRegion);
         inputFieldRegion.width = param1.width;
         inputFieldRegion.height = param1.height;
      }
      
      private function onDeactivate(param1:_SafeCls_5966) : void
      {
         var _loc2_:WiredVariable = null;
         if(_SafeStr_7322)
         {
            _loc2_ = filteredVariableByDisplayName(inputField.text);
            if(_loc2_ != null)
            {
               select(_loc2_);
            }
            else
            {
               select(_selected);
            }
            _SafeStr_7322 = false;
         }
         collapseView();
      }
      
      private function filteredVariableByDisplayName(param1:String) : WiredVariable
      {
         var _loc2_:String = null;
         for each(var _loc3_ in _SafeStr_7777)
         {
            if(!(_SafeStr_8048 != null && !_SafeStr_8048(_loc3_)))
            {
               if(_loc3_.variableName.toLowerCase() == param1.toLowerCase())
               {
                  return _loc3_;
               }
               _loc2_ = _loc3_.variableName;
               if(param1.toLowerCase() == _loc2_.toLowerCase())
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function onKeyUp(param1:WindowKeyboardEvent) : void
      {
         var _loc4_:WiredVariable = null;
         var _loc3_:TabButtonView = null;
         var _loc5_:VariableNodeListView = null;
         var _loc2_:VariableNode = null;
         if(param1.keyCode == 27)
         {
            collapseView();
         }
         else if(param1.keyCode == 13)
         {
            _loc4_ = filteredVariableByDisplayName(inputField.text);
            if(_loc4_ != null)
            {
               select(_loc4_);
               return;
            }
            if(inputField.text == "")
            {
               select(null);
               return;
            }
            if(_SafeStr_6699 != null && _isExpanded)
            {
               _loc3_ = _SafeStr_6699.selectedTab;
               if(_loc3_ != null && _loc3_.tabConfig.tabId == TabButtonConfigs._SafeStr_9491)
               {
                  _loc5_ = _SafeStr_6699.activeItemsView;
                  if(_loc5_ != null && _loc5_.childNodes.length >= 1)
                  {
                     _loc2_ = _loc5_.childNodes[0].variableNode;
                     if(_loc2_.variable != null && _loc2_.canBeSelected(this))
                     {
                        select(_loc2_.variable);
                     }
                  }
                  else
                  {
                     select(null);
                  }
               }
            }
         }
      }
      
      private function onChangeQuery(param1:_SafeCls_5966) : void
      {
         if(_isExpanded && _SafeStr_6699 != null)
         {
            _SafeStr_6699.selectTab(_SafeStr_6699.tabById(TabButtonConfigs._SafeStr_9491),true);
         }
         updatePlaceholder();
         _SafeStr_7322 = true;
      }
      
      private function updatePlaceholder() : void
      {
         cancelSearchButton.visible = inputField.text.length > 0;
         inputPlaceholderText.visible = inputField.text.length == 0;
      }
      
      private function onTextRegionClick(param1:WindowMouseEvent) : void
      {
         inputField.focus();
         expandView();
      }
      
      private function onCancelSearch(param1:WindowMouseEvent) : void
      {
         inputField.text = "";
         select(null);
         updatePlaceholder();
         inputField.focus();
         expandView();
      }
      
      public function get showFilteredVariables() : Boolean
      {
         return _SafeStr_10100;
      }
      
      public function get variableFilter() : Function
      {
         return _SafeStr_8048;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6699 != null)
         {
            _SafeStr_7428.desktop.removeChild(_SafeStr_7428);
            _SafeStr_6699.dispose();
            _SafeStr_6699 = null;
         }
         _container = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set width(param1:int) : void
      {
         _container.width = param1;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _container;
      }
      
      private function get collapsedView() : _SafeCls_6057
      {
         return _container.findChildByName("collapsed_view") as _SafeCls_6057;
      }
      
      private function get expandedWindowWrapper() : _SafeCls_5986
      {
         return _SafeStr_7428;
      }
      
      private function get inputFieldRegion() : IRegionWindow
      {
         return _SafeStr_8875;
      }
      
      private function get inputPlaceholderText() : ITextWindow
      {
         return _SafeStr_8875.findChildByName("input_placeholder_text") as ITextWindow;
      }
      
      public function get inputField() : ITextFieldWindow
      {
         return _SafeStr_8875.findChildByName("input_field") as ITextFieldWindow;
      }
      
      private function get searchWrapperCollapsed() : _SafeCls_5986
      {
         return _container.findChildByName("search_wrapper_collapsed") as _SafeCls_5986;
      }
      
      private function get searchWrapperExpanded() : _SafeCls_5986
      {
         return _SafeStr_7428.findChildByName("search_wrapper_expanded") as _SafeCls_5986;
      }
      
      private function get cancelSearchButton() : IRegionWindow
      {
         return _SafeStr_7428.findChildByName("cancel_search") as IRegionWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2125 = "_-fl"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6443 = "_-Ug"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_3682 = "_-Z1G"
 * @identifier _SafeStr_6699 = "_-w0"
 * @identifier _SafeStr_7322 = "_-01R"
 * @identifier _SafeStr_7428 = "_-C22"
 * @identifier _SafeStr_7667 = "_-fa"
 * @identifier _SafeStr_7777 = "_-612"
 * @identifier _SafeStr_8048 = "_-Q"
 * @identifier _SafeStr_8176 = "_-D1W"
 * @identifier _SafeStr_8399 = "_-02x"
 * @identifier _SafeStr_8875 = "_-D2e"
 * @identifier _SafeStr_9491 = "_-Jx"
 * @identifier _SafeStr_9550 = "_-QW"
 * @identifier _SafeStr_10100 = "_-hm"
 * @identifier _SafeStr_10123 = "_-K2v"
 * @identifier _SafeStr_10131 = "_-qm"
 */
