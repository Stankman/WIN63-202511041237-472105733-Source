package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNodeListView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfig;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfigs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonView;
   
   public class ExpandedVariablePickerView implements _SafeCls_47
   {
      
      private var _picker:NewVariablePicker;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9003:IRegionWindow;
      
      private var _overviewTemplate:_SafeCls_6057;
      
      private var _SafeStr_8154:Vector.<TabButtonView>;
      
      private var _SafeStr_8167:TabButtonConfigs;
      
      private var _SafeStr_6920:TabButtonView;
      
      private var _SafeStr_6773:VariableNodeListView;
      
      private var _disposed:Boolean = false;
      
      public function ExpandedVariablePickerView(param1:NewVariablePicker, param2:_SafeCls_5986)
      {
         super();
         _picker = param1;
         _window = param2;
         _SafeStr_9003 = buttonList.removeListItemAt(0) as IRegionWindow;
         _overviewTemplate = contentBox.removeChild(contentBox.getChildByName("variable_overview_template")) as _SafeCls_6057;
         contentBox.removeChild(contentBox.getChildByName("node_template"));
         _SafeStr_8167 = new TabButtonConfigs(param1);
         _SafeStr_8154 = new Vector.<TabButtonView>();
         expandedWindow.width = param1.window.width;
         var _loc5_:int = (expandedWindow.width - 3) / _SafeStr_8167.tabButtons.length;
         var _loc4_:int = _loc5_ % _SafeStr_8167.tabButtons.length;
         for each(var _loc6_ in _SafeStr_8167.tabButtons)
         {
            var _loc7_:int = 0;
            if(_loc4_ > 0)
            {
               _loc7_ = 0 + 1;
               _loc4_ -= 1;
            }
            var _loc3_:TabButtonView = new TabButtonView(this,_loc6_,_loc5_ + 0);
            _SafeStr_8154.push(null);
            buttonList.addListItem(null.window);
         }
      }
      
      internal function onHide() : void
      {
         if(_SafeStr_6773 != null)
         {
            contentBox.removeChild(_SafeStr_6773.window);
            _SafeStr_6773.dispose();
            _SafeStr_6773 = null;
         }
      }
      
      internal function onVisible() : void
      {
         loadTab(_SafeStr_6920.tabConfig);
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _picker.roomEvents;
      }
      
      public function tabById(param1:int) : TabButtonView
      {
         for each(var _loc2_ in _SafeStr_8154)
         {
            if(_loc2_.tabConfig.tabId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get selectedTab() : TabButtonView
      {
         return _SafeStr_6920;
      }
      
      public function get activeItemsView() : VariableNodeListView
      {
         return _SafeStr_6773;
      }
      
      public function selectTab(param1:TabButtonView, param2:Boolean = false) : void
      {
         if(_SafeStr_6920 == param1)
         {
            if(param2 && _SafeStr_6920 != null)
            {
               loadTab(_SafeStr_6920.tabConfig);
            }
            return;
         }
         if(_SafeStr_6920 != null)
         {
            _SafeStr_6920.active = false;
            _SafeStr_6920 = null;
         }
         if(param1 != null)
         {
            _SafeStr_6920 = param1;
            _SafeStr_6920.active = true;
            loadTab(_SafeStr_6920.tabConfig);
         }
         _picker.inputField.focus();
      }
      
      public function loadTab(param1:TabButtonConfig) : void
      {
         var _loc2_:* = undefined;
         if(_SafeStr_6773 != null)
         {
            contentBox.removeChild(_SafeStr_6773.window);
            _SafeStr_6773.dispose();
            _SafeStr_6773 = null;
         }
         var _loc3_:VariableNode = param1.filteredVariables();
         if(_loc3_.childrenCount == 0)
         {
            emptyContainer.visible = true;
            contentBox.height = emptyContainer.height;
         }
         else
         {
            _loc2_ = _loc3_.children;
            emptyContainer.visible = false;
            _SafeStr_6773 = new VariableNodeListView(_picker,_loc2_,contentBox.width,true);
            contentBox.addChild(_SafeStr_6773.window);
            contentBox.height = _SafeStr_6773.window.height;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         buttonList.removeListItems();
         for each(var _loc1_ in _SafeStr_8154)
         {
            _loc1_.dispose();
         }
         if(_SafeStr_6773 != null)
         {
            _SafeStr_6773.dispose();
            _SafeStr_6773 = null;
         }
         _SafeStr_8154 = null;
         _picker = null;
         _window = null;
         _SafeStr_9003 = null;
         _SafeStr_8167 = null;
         _SafeStr_6920 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get tabButtonTemplate() : IRegionWindow
      {
         return _SafeStr_9003;
      }
      
      public function get overviewTemplate() : _SafeCls_6057
      {
         return _overviewTemplate;
      }
      
      private function get buttonList() : IItemListWindow
      {
         return _window.findChildByName("button_list") as IItemListWindow;
      }
      
      private function get expandedWindow() : _SafeCls_6057
      {
         return _window.findChildByName("expanded_view") as _SafeCls_6057;
      }
      
      private function get contentBox() : _SafeCls_5986
      {
         return _window.findChildByName("content_box") as _SafeCls_5986;
      }
      
      private function get emptyContainer() : _SafeCls_5986
      {
         return _window.findChildByName("empty_container") as _SafeCls_5986;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_6773 = "_-e7"
 * @identifier _SafeStr_6920 = "_-21U"
 * @identifier _SafeStr_8154 = "_-e1K"
 * @identifier _SafeStr_8167 = "_-D2z"
 * @identifier _SafeStr_9003 = "_-Q10"
 */
