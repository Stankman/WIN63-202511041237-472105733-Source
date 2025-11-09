package com.sulake.habbo.navigator.view
{
   import _SafePkg_205._SafeCls_2030;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.context.SearchContext;
   
   public class QuickLinksView
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_7641:IRegionWindow;
      
      private var _itemList:IItemListWindow;
      
      private var _SafeStr_7696:Array = [];
      
      private var _SafeStr_8587:Array = [];
      
      public function QuickLinksView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function set itemList(param1:IItemListWindow) : void
      {
         _itemList = param1;
      }
      
      public function set template(param1:IRegionWindow) : void
      {
         _SafeStr_7641 = param1;
      }
      
      public function setQuickLinks(param1:Vector.<_SafeCls_2030>) : void
      {
         _itemList.removeListItems();
         _SafeStr_7696 = [];
         _SafeStr_8587 = [];
         var _loc2_:int = 0;
         while(0 < param1.length)
         {
            var _loc4_:IRegionWindow = IRegionWindow(_SafeStr_7641.clone());
            _loc4_.id = 0;
            var _loc3_:ITextWindow = ITextWindow(null.findChildByName("quick_link_text"));
            null.caption = _navigator.localization.getLocalization("navigator.searchcode.title." + param1[0].searchCode,param1[0].searchCode) + (param1[0].filter != "" ? " - " + param1[0].filter : "");
            if(param1[0].searchCode.indexOf("category__") == 0)
            {
               null.caption = param1[0].searchCode.substr("category__".length) + (param1[0].filter != "" ? " - " + param1[0].filter : "");
            }
            null.procedure = listItemProcedure;
            _SafeStr_7696.push(new SearchContext(param1[0].searchCode,param1[0].filter));
            _SafeStr_8587.push(param1[0].id);
            _itemList.addListItem(null);
            _loc2_++;
         }
      }
      
      private function listItemProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(param2 is IRegionWindow)
            {
               if(_SafeStr_7696.length > param2.id)
               {
                  _navigator.performSearchByContext(_SafeStr_7696[param2.id]);
                  _navigator.trackEventLog("savedsearch.execute","SavedSearch",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_7696[param2.id].searchCode,_SafeStr_7696[param2.id].filtering));
               }
            }
            else if(param2 is _SafeCls_6112)
            {
               _navigator.deleteSavedSearch(_SafeStr_8587[param2.parent.id]);
            }
         }
         else if(param1.type == "WME_OVER")
         {
            if(param2 is IRegionWindow)
            {
               _SafeCls_6112(IRegionWindow(param2).getChildAt(1)).visible = true;
            }
            else if(param2 is _SafeCls_6112)
            {
               param2.visible = true;
            }
         }
         else if(param1.type == "WME_OUT" && param2 is IRegionWindow)
         {
            _SafeCls_6112(IRegionWindow(param2).getChildAt(1)).visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2030 = "_-02L"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafeStr_7641 = "_-bR"
 * @identifier _SafeStr_7696 = "_-X3"
 * @identifier _SafeStr_8587 = "_-f1f"
 */
