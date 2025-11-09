package com.sulake.habbo.roomevents.wired_menu.variables_management.overview
{
   import _SafePkg_1458.WiredUserVariablesElement;
   import _SafePkg_1458.WiredUserVariablesPage;
   import _SafePkg_304._SafeCls_1093;
   import _SafePkg_2064.WiredVariable;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.common.PagedTableView;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   
   public class VariableManagementOverviewView extends PagedTableView
   {
      
      public static const REQUEST_PAGE_RATELIMIT:uint = 280;
      
      public static const LOG_COLUMN_USERTYPE:String = "usertype";
      
      public static const LOG_COLUMN_NAME:String = "name";
      
      public static const LOG_COLUMN_CREATION_TIME:String = "creation_time";
      
      public static const LOG_COLUMN_LAST_UPDATE_TIME:String = "last_update_time";
      
      public static const _SafeStr_10696:String = "value";
      
      public static const LOG_COLUMN_MANAGE:String = "manage";
      
      private var _SafeStr_2452:VariableManagementOverviewController;
      
      private var _ignoreDropmenuEvents:Boolean = false;
      
      public function VariableManagementOverviewView(param1:VariableManagementOverviewController, param2:_SafeCls_4295)
      {
         super(param1.assets.getAssetByName("variables_management_overview_xml"),param2,param1.localizationManager);
         _SafeStr_2452 = param1;
         userTypeMenu.addEventListener("WE_SELECT",onSelectFilter);
         sortTypeMenu.addEventListener("WE_SELECT",onSelectFilter);
         userTypeMenu.addEventListener("WE_SELECTED",onSelectedFilter);
         sortTypeMenu.addEventListener("WE_SELECTED",onSelectedFilter);
      }
      
      public function displayNewPage() : void
      {
         if(_SafeStr_2452.page == null)
         {
            return;
         }
         var _loc2_:WiredUserVariablesPage = _SafeStr_2452.page;
         var _loc4_:String = _loc2_.variableId;
         var _loc3_:WiredVariable = _SafeStr_2452.roomEvents.variablesSynchronizer.getCachedVariableById(_loc4_);
         if(_loc3_ == null)
         {
            return;
         }
         variableNameValue.text = _loc3_?.variableName;
         userTypeOption = _loc2_.userTypeFilter;
         sortTypeOption = _loc2_.sortTypFilter;
         onPageLoaded();
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc5_ in _loc2_.elements)
         {
            _loc1_.push(new VariableManagementOverviewTableObject(_SafeStr_2452,_loc5_,_loc3_));
         }
         _SafeStr_7049.setObjects(_loc1_);
         _SafeStr_7049.scrollToTop();
         _window.activate();
      }
      
      override protected function createTable() : void
      {
         _SafeStr_7049 = new TableView(_windowManager,tableViewContainer,true);
         var _loc1_:Array = [new TableColumn("usertype",loc("wiredmenu.variable_management.col.usertype"),0.1),new TableColumn("name",loc("wiredmenu.variable_management.col.name"),0.18),new TableColumn("creation_time",loc("wiredmenu.variable_management.col.creation_time"),0.21),new TableColumn("last_update_time",loc("wiredmenu.variable_management.col.last_update_time"),0.21),new TableColumn("value",loc("wiredmenu.variable_management.col.value"),0.18),new TableColumn("manage",loc("wiredmenu.variable_management.col.manage"),0.12)];
         _SafeStr_7049.initialize(Vector.<TableColumn>(_loc1_),true,true);
      }
      
      override protected function calculateLastPage() : int
      {
         if(_SafeStr_2452.page == null)
         {
            return -1;
         }
         return Math.max(_SafeStr_2452.page.totalEntries - 1,0) / VariableManagementConfig.PAGE_SIZE + 1;
      }
      
      override protected function currentPage() : int
      {
         if(_SafeStr_2452.page == null)
         {
            return -1;
         }
         return _SafeStr_2452.page.currentPage;
      }
      
      override protected function requestPageRatelimit() : int
      {
         return 280;
      }
      
      override protected function pagingTextKey() : String
      {
         return "wiredmenu.variable_management.bottom_text";
      }
      
      override protected function totalEntries() : int
      {
         if(_SafeStr_2452.page == null)
         {
            return -1;
         }
         return _SafeStr_2452.page.totalEntries;
      }
      
      private function requestPageWithFilters(param1:int, param2:int, param3:int) : Boolean
      {
         if(!super.requestPage(param1))
         {
            return false;
         }
         var _loc4_:WiredUserVariablesPage = _SafeStr_2452.page;
         if(_loc4_ == null)
         {
            return false;
         }
         if(param2 == 2147483647)
         {
            param2 = _loc4_.sortTypFilter;
         }
         if(param3 == 2147483647)
         {
            param3 = _loc4_.userTypeFilter;
         }
         _SafeStr_2452.send(new _SafeCls_1093(_loc4_.variableId,param1,VariableManagementConfig.PAGE_SIZE,param2,param3));
         onPageLoaded();
         return true;
      }
      
      override protected function requestPage(param1:int) : Boolean
      {
         return requestPageWithFilters(param1,2147483647,2147483647);
      }
      
      private function onSelectFilter(param1:_SafeCls_5966) : void
      {
         if(_ignoreDropmenuEvents)
         {
            return;
         }
         if(!canRequestNewPage(false))
         {
            param1.preventWindowOperation();
         }
      }
      
      private function onSelectedFilter(param1:_SafeCls_5966) : void
      {
         if(_ignoreDropmenuEvents)
         {
            return;
         }
         if(!canRequestNewPage(false))
         {
            return;
         }
         requestPageWithFilters(1,sortTypeOption,userTypeOption);
      }
      
      private function set sortTypeOption(param1:int) : void
      {
         _ignoreDropmenuEvents = true;
         sortTypeMenu.selection = param1;
         _ignoreDropmenuEvents = false;
      }
      
      private function get sortTypeOption() : int
      {
         return sortTypeMenu.selection;
      }
      
      private function set userTypeOption(param1:int) : void
      {
         var _loc2_:* = param1;
         if(_loc2_ == 4)
         {
            _loc2_ = 3;
         }
         else if(_loc2_ != 1 && _loc2_ != 2)
         {
            _loc2_ = 0;
         }
         _ignoreDropmenuEvents = true;
         userTypeMenu.selection = _loc2_;
         _ignoreDropmenuEvents = false;
      }
      
      private function get userTypeOption() : int
      {
         var _loc1_:int = userTypeMenu.selection;
         if(_loc1_ == 3)
         {
            return 4;
         }
         if(_loc1_ == 1 || _loc1_ == 2)
         {
            return _loc1_;
         }
         return -1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_2452 = null;
      }
      
      private function get variableNameValue() : ITextWindow
      {
         return _window.findChildByName("variable_name_value") as ITextWindow;
      }
      
      private function get userTypeMenu() : _SafeCls_6144
      {
         return _window.findChildByName("user_type_menu") as _SafeCls_6144;
      }
      
      private function get sortTypeMenu() : _SafeCls_6144
      {
         return _window.findChildByName("sort_type_menu") as _SafeCls_6144;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1093 = "_-C1l"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_304 = "_-A2k"
 * @identifier _SafePkg_1458 = "_-31P"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7049 = "_-q1P"
 * @identifier _SafeStr_10696 = "_-018"
 */
