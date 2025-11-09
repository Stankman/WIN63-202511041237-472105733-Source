package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_205._SafeCls_2101;
   import _SafePkg_205._SafeCls_1971;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import flash.utils.Dictionary;
   
   public class BlockResultsView
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _itemList:IItemListWindow;
      
      private var _SafeStr_7923:CategoryElementFactory;
      
      private var _SafeStr_6918:Dictionary = new Dictionary();
      
      private var _SafeStr_8166:Dictionary = new Dictionary();
      
      private var _SafeStr_8063:Dictionary = new Dictionary();
      
      public function BlockResultsView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function get itemList() : IItemListWindow
      {
         return _itemList;
      }
      
      public function set itemList(param1:IItemListWindow) : void
      {
         _itemList = param1;
         _itemList.disableAutodrag = true;
      }
      
      public function set categoryElementFactory(param1:CategoryElementFactory) : void
      {
         _SafeStr_7923 = param1;
      }
      
      public function displayCurrentResults() : void
      {
         if(_navigator.currentResults == null)
         {
            return;
         }
         _SafeStr_8166 = new Dictionary();
         _SafeStr_6918 = new Dictionary();
         _SafeStr_8063 = new Dictionary();
         _itemList.destroyListItems();
         if(_navigator.currentResults.resultSet.blocks.length == 0)
         {
            _itemList.addListItem(_SafeStr_7923.getNoResultsELement());
         }
         else
         {
            var _loc4_:_SafeCls_1971 = _navigator.currentResults.resultSet;
            var _loc2_:int = 0;
            while(0 < null.blocks.length)
            {
               var _loc3_:_SafeCls_2101 = null.blocks[0];
               var _loc1_:_SafeCls_5959 = renderCurrentResultsBlock(0,(!isMinimized(null.searchCode) || isSingleBlock(null)) && !null.forceClosed);
               null.id = 0;
               _itemList.addListItem(null);
               _SafeStr_8166[0] = null;
               _SafeStr_6918[0] = null.searchCode;
               _SafeStr_8063[0] = null.viewMode;
               _loc2_++;
            }
         }
         _itemList.arrangeListItems();
      }
      
      public function onCategoryShowMoreClicked(param1:_SafeCls_5966) : void
      {
         _navigator.performSearch(_SafeStr_6918[param1.window.id],_navigator.currentResults.filteringData);
         _navigator.trackEventLog("browse.expandsearch","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_6918[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryBackClicked(param1:_SafeCls_5966) : void
      {
         _navigator.goBack();
      }
      
      public function onCategoryCollapseClicked(param1:_SafeCls_5966) : void
      {
         _navigator.sendAddCollapsedCategory(_SafeStr_6918[param1.window.id]);
         _navigator.collapsedCategories.push(_SafeStr_6918[param1.window.id]);
         replaceBlock(param1.window.id,false);
         _navigator.trackEventLog("browse.collapsecategory","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_6918[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryExpandClicked(param1:_SafeCls_5966) : void
      {
         _navigator.sendRemoveCollapsedCategory(_SafeStr_6918[param1.window.id]);
         _navigator.collapsedCategories.splice(_navigator.collapsedCategories.indexOf(_SafeStr_6918[param1.window.id]),1);
         replaceBlock(param1.window.id,true);
         _navigator.trackEventLog("browse.uncollapsecategory","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_6918[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryAddQuickLinkClicked(param1:_SafeCls_5966) : void
      {
         _navigator.addSavedSearch(_SafeStr_6918[param1.window.id],_navigator.currentResults.filteringData);
      }
      
      public function onCategoryToggleModeClicked(param1:_SafeCls_5966) : void
      {
         var _loc2_:int = getToggledViewMode(_SafeStr_8063[param1.window.id]);
         _navigator.toggleSearchCodeViewMode(_SafeStr_6918[param1.window.id],_loc2_);
         _navigator.currentResults.resultSet.blocks[param1.window.id].viewMode = _loc2_;
         replaceBlock(param1.window.id,true);
         _SafeStr_8063[param1.window.id] = _loc2_;
      }
      
      private function getToggledViewMode(param1:int) : int
      {
         if(param1 == 0)
         {
            return 1;
         }
         return 0;
      }
      
      public function get itemListWidth() : int
      {
         return _itemList.width;
      }
      
      private function isMinimized(param1:String) : Boolean
      {
         return _navigator.collapsedCategories.indexOf(param1) != -1;
      }
      
      private function isSingleBlock(param1:_SafeCls_1971) : Boolean
      {
         return param1.blocks.length == 1;
      }
      
      private function renderCurrentResultsBlock(param1:int, param2:Boolean) : _SafeCls_5959
      {
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2101 = _navigator.currentResults.resultSet.blocks[param1];
         var _loc4_:String = _loc3_.text == "" ? "${navigator.searchcode.title." + _loc3_.searchCode + "}" : _loc3_.text;
         if(param2)
         {
            _loc5_ = !_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA") && _navigator.currentResults.searchCodeOriginal != "official_view" ? 0 : _loc3_.viewMode;
            return _SafeStr_7923.getOpenCategoryElement(_loc3_.guestRooms,_loc4_,param1,_loc3_.actionAllowed,_loc5_);
         }
         return _SafeStr_7923.getCollapsedCategoryElement(_loc4_,param1,_loc3_.actionAllowed);
      }
      
      private function replaceBlock(param1:int, param2:Boolean) : void
      {
         var _loc4_:int = _itemList.getListItemIndex(_SafeStr_8166[param1]);
         _itemList.removeListItemAt(_loc4_);
         var _loc3_:_SafeCls_5959 = renderCurrentResultsBlock(param1,param2);
         _loc3_.id = param1;
         _itemList.addListItemAt(_loc3_,_loc4_);
         _SafeStr_8166[param1] = _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1971 = "_-aF"
 * @identifier _SafeCls_2101 = "_-H1"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafeStr_6918 = "_-OM"
 * @identifier _SafeStr_7923 = "_-k1"
 * @identifier _SafeStr_8063 = "_-F12"
 * @identifier _SafeStr_8166 = "_-22S"
 */
