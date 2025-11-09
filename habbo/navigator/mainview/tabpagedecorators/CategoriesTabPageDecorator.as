package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class CategoriesTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      public function CategoriesTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_5986) : void
      {
      }
      
      public function tabSelected() : void
      {
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         _navigator.mainViewCtrl.startSearch(6,21);
      }
      
      public function refreshFooter(param1:_SafeCls_5986) : void
      {
      }
      
      public function setSubSelection(param1:int) : void
      {
      }
      
      public function get filterCategory() : String
      {
         return null;
      }
      
      public function processSearchParam(param1:String) : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 */
