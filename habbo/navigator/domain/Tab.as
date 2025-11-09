package com.sulake.habbo.navigator.domain
{
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.ITabPageDecorator;
   
   public class Tab
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_8427:int;
      
      private var _button:ITabButtonWindow;
      
      private var _SafeStr_10070:ITabPageDecorator;
      
      private var _selected:Boolean;
      
      private var _searchMsg:int;
      
      public function Tab(param1:HabboNavigator, param2:int, param3:int, param4:ITabPageDecorator, param5:int = 1)
      {
         super();
         _navigator = param1;
         _SafeStr_2485 = param2;
         _SafeStr_8427 = param3;
         _SafeStr_10070 = param4;
         _searchMsg = param5;
      }
      
      public function sendSearchRequest() : void
      {
         var _loc1_:Boolean = Boolean(_navigator.context.configuration.getBoolean("navigator.2014.personalized.navigator"));
         if(_loc1_ && id == 2)
         {
            _SafeStr_8427 = 22;
         }
         _navigator.mainViewCtrl.startSearch(_SafeStr_2485,_SafeStr_8427,"-1",_searchMsg);
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get defaultSearchType() : int
      {
         return _SafeStr_8427;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get tabPageDecorator() : ITabPageDecorator
      {
         return _SafeStr_10070;
      }
      
      public function get searchMsg() : int
      {
         return _searchMsg;
      }
      
      public function get button() : ITabButtonWindow
      {
         return _button;
      }
      
      public function set button(param1:ITabButtonWindow) : void
      {
         _button = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_8427 = "_-j1M"
 * @identifier _SafeStr_10070 = "_-M24"
 */
