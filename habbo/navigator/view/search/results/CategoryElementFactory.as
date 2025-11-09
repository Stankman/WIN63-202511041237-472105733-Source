package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class CategoryElementFactory
   {
      
      private static const MARGIN_LAYOUT_CATEGORY_CONTAINER:int = 13;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_6863:BlockResultsView;
      
      private var _SafeStr_7634:RoomEntryElementFactory;
      
      private var _SafeStr_9452:_SafeCls_5986;
      
      private var _SafeStr_9516:_SafeCls_5986;
      
      private var _SafeStr_9945:_SafeCls_5986;
      
      public function CategoryElementFactory(param1:HabboNewNavigator, param2:RoomEntryElementFactory)
      {
         super();
         _navigator = param1;
         _SafeStr_7634 = param2;
      }
      
      public function set blockResultsView(param1:BlockResultsView) : void
      {
         _SafeStr_6863 = param1;
      }
      
      public function set categoryTemplate(param1:_SafeCls_5986) : void
      {
         _SafeStr_9452 = param1;
      }
      
      public function set collapsedCategoryTemplate(param1:_SafeCls_5986) : void
      {
         _SafeStr_9516 = param1;
      }
      
      public function set noResultsTemplate(param1:_SafeCls_5986) : void
      {
         _SafeStr_9945 = param1;
      }
      
      public function getOpenCategoryElement(param1:Vector.<_SafeCls_1994>, param2:String, param3:int = -1, param4:int = 0, param5:int = -1) : _SafeCls_5986
      {
         var headerControls:IItemListWindow;
         var roomList:IItemListWindow;
         var colorMod:uint;
         var color:int;
         var colorModAccumulator:int;
         var currentTileContainer:IItemListWindow;
         var guestRoom:_SafeCls_1994;
         var alternatingColor:int;
         var guestRooms:Vector.<_SafeCls_1994> = param1;
         var title:String = param2;
         var showMoreId:int = param3;
         var actionAllowed:int = param4;
         var resultMode:int = param5;
         var container:_SafeCls_5986 = _SafeCls_5986(_SafeStr_9452.clone());
         container.width = _SafeStr_6863.itemListWidth - 13;
         container.height = 16 + _SafeStr_7634.rowEntryTemplateHeight * (guestRooms.length + 1);
         container.findChildByName("category_name").caption = title;
         container.findChildByName("category_back").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryBackClicked);
         container.findChildByName("category_back").visible = actionAllowed == 2;
         container.findChildByName("category_collapse").visible = actionAllowed != 2;
         container.findChildByName("category_collapse").id = showMoreId;
         container.findChildByName("category_collapse").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryCollapseClicked);
         container.findChildByName("category_name_region").id = showMoreId;
         container.findChildByName("category_name_region").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryCollapseClicked);
         container.findChildByName("category_show_more").id = showMoreId;
         container.findChildByName("category_show_more").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryShowMoreClicked);
         container.findChildByName("category_show_more").visible = actionAllowed == 1;
         container.findChildByName("category_add_quick_link").id = showMoreId;
         container.findChildByName("category_add_quick_link").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryAddQuickLinkClicked);
         container.findChildByName("category_content_background").background = true;
         container.findChildByName("category_content_background").height = 12 + _SafeStr_7634.rowEntryTemplateHeight * (guestRooms.length + 1);
         container.findChildByName("category_add_quick_link").visible = _navigator.currentResults.searchCodeOriginal.indexOf("official_view") == -1;
         headerControls = IItemListWindow(container.findChildByName("category_controls_itemlist"));
         if(_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA"))
         {
            headerControls.getListItemByName("category_toggle_tiles").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryToggleModeClicked);
            headerControls.getListItemByName("category_toggle_tiles").id = showMoreId;
            headerControls.getListItemByName("category_toggle_tiles").visible = resultMode == 0;
            headerControls.getListItemByName("category_toggle_rows").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryToggleModeClicked);
            headerControls.getListItemByName("category_toggle_rows").id = showMoreId;
            headerControls.getListItemByName("category_toggle_rows").visible = resultMode == 1;
         }
         else
         {
            headerControls.removeListItem(headerControls.getListItemByName("category_toggle_tiles"));
            headerControls.removeListItem(headerControls.getListItemByName("category_toggle_rows"));
         }
         headerControls.arrangeListItems();
         roomList = IItemListWindow(container.findChildByName("category_content"));
         if(resultMode == 0)
         {
            roomList.spacing = 0;
         }
         colorMod = 9412607;
         color = -1;
         colorModAccumulator = 1;
         currentTileContainer = null;
         for each(guestRoom in guestRooms)
         {
            alternatingColor = int(colorModAccumulator % 2 == 0 ? color : colorMod);
            if(resultMode == 0)
            {
               roomList.addListItem(_SafeStr_7634.getNewRowElement(guestRoom,alternatingColor));
               colorModAccumulator = colorModAccumulator + 1;
            }
            else
            {
               if(!currentTileContainer)
               {
                  currentTileContainer = _SafeStr_7634.getNewTileContainerElement();
                  roomList.addListItem(currentTileContainer);
                  currentTileContainer.addEventListener("WME_WHEEL",function(param1:WindowMouseEvent):void
                  {
                     _SafeStr_6863.itemList.scrollWithWheel(param1.delta);
                  });
               }
               currentTileContainer.addListItem(_SafeStr_7634.getNewTileElement(guestRoom,alternatingColor));
               if(currentTileContainer.numListItems >= 3)
               {
                  currentTileContainer = null;
                  colorModAccumulator = colorModAccumulator + 1;
               }
            }
         }
         roomList.arrangeListItems();
         return container;
      }
      
      public function getCollapsedCategoryElement(param1:String, param2:int = -1, param3:int = 0) : _SafeCls_5986
      {
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_9516.clone());
         _loc4_.findChildByName("category_name").caption = param1;
         _loc4_.findChildByName("category_show_more").id = param2;
         _loc4_.findChildByName("category_show_more").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryShowMoreClicked);
         _loc4_.findChildByName("category_show_more").visible = param3 == 1;
         _loc4_.findChildByName("category_expand").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryExpandClicked);
         _loc4_.findChildByName("category_expand").id = param2;
         _loc4_.findChildByName("category_name_region").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryExpandClicked);
         _loc4_.findChildByName("category_name_region").id = param2;
         _loc4_.findChildByName("category_add_quick_link").addEventListener("WME_CLICK",_SafeStr_6863.onCategoryAddQuickLinkClicked);
         _loc4_.findChildByName("category_add_quick_link").id = param2;
         _loc4_.findChildByName("category_add_quick_link").visible = _navigator.currentResults.searchCodeOriginal.indexOf("official_view") == -1;
         _loc4_.width = _SafeStr_6863.itemListWidth - 13;
         IItemListWindow(_loc4_.findChildByName("category_controls_itemlist")).arrangeListItems();
         return _loc4_;
      }
      
      public function getNoResultsELement() : _SafeCls_5986
      {
         return _SafeCls_5986(_SafeStr_9945.clone());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6863 = "_-Y0"
 * @identifier _SafeStr_7634 = "_-Ex"
 * @identifier _SafeStr_9452 = "_-fO"
 * @identifier _SafeStr_9516 = "_-01m"
 * @identifier _SafeStr_9945 = "_-G1Q"
 */
