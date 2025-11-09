package com.sulake.habbo.navigator.view
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class TopViewSelector
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_7641:ITabButtonWindow;
      
      private var _tabContext:ITabContextWindow;
      
      public function TopViewSelector(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function set template(param1:ITabButtonWindow) : void
      {
         _SafeStr_7641 = param1;
      }
      
      public function set tabContext(param1:ITabContextWindow) : void
      {
         _tabContext = param1;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc3_:String = null;
         var _loc2_:ITabButtonWindow = null;
         clearTabs();
         _loc1_ = 0;
         while(_loc1_ < _navigator.contextContainer.getTopLevelSearches().length)
         {
            _loc3_ = _navigator.contextContainer.getTopLevelSearches()[_loc1_];
            _loc2_ = ITabButtonWindow(_SafeStr_7641.clone());
            _loc2_.caption = "${navigator.toplevelview." + _loc3_ + "}";
            _loc2_.id = _loc1_;
            _loc2_.procedure = topViewSelectorButtonProcedure;
            _tabContext.addTabItem(_loc2_);
            _loc1_++;
         }
      }
      
      public function selectTabByIndex(param1:int) : void
      {
         _tabContext.selector.setSelected(_tabContext.getTabItemAt(param1));
      }
      
      private function clearTabs() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _tabContext.numTabItems)
         {
            _tabContext.removeTabItem(_tabContext.getTabItemAt(0));
            _loc1_++;
         }
      }
      
      private function topViewSelectorButtonProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_navigator.contextContainer.getTopLevelSearches().length > param2.id)
            {
               _navigator.performSearch(_navigator.contextContainer.getTopLevelSearches()[param2.id],"",_navigator.view.currentFilterText());
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_7641 = "_-bR"
 */
