package com.sulake.habbo.navigator.domain
{
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.mainview.*;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.*;
   import flash.utils.Dictionary;
   
   public class Tabs
   {
      
      public static const TAB_EVENTS:int = 1;
      
      public static const TAB_ROOMS:int = 2;
      
      public static const TAB_ME:int = 3;
      
      public static const TAB_OFFICIAL:int = 4;
      
      public static const TAB_SEARCH:int = 5;
      
      public static const TAB_CATEGORIES:int = 6;
      
      public static const SEARCHTYPE_POPULAR_ROOMS:int = 1;
      
      public static const SEARCHTYPE_ROOMS_WITH_HIGHEST_SCORE:int = 2;
      
      public static const SEARCHTYPE_MY_FRIENDS_ROOMS:int = 3;
      
      public static const SEARCHTYPE_ROOMS_WHERE_MY_FRIENDS_ARE:int = 4;
      
      public static const SEARCHTYPE_MY_ROOMS:int = 5;
      
      public static const SEARCHTYPE_MY_FAVOURITES:int = 6;
      
      public static const _SafeStr_10970:int = 7;
      
      public static const SEARCHTYPE_TEXT_SEARCH:int = 8;
      
      public static const SEARCHTYPE_TAG_SEARCH:int = 9;
      
      public static const SEARCHTYPE_ROOM_NAME_SEARCH:int = 10;
      
      public static const SEARCHTYPE_OFFICIALROOMS:int = 11;
      
      public static const _SafeStr_10301:int = 12;
      
      public static const SEARCHTYPE_GROUP_NAME_SEARCH:int = 13;
      
      public static const SEARCHTYPE_GUILD_BASES:int = 14;
      
      public static const SEARCHTYPE_COMPETITION_ROOMS:int = 15;
      
      public static const _SafeStr_10777:int = 16;
      
      public static const _SafeStr_10396:int = 17;
      
      public static const _SafeStr_10730:int = 18;
      
      public static const SEARCHTYPE_MY_GUILD_BASES:int = 19;
      
      public static const SEARCHTYPE_BY_OWNER:int = 20;
      
      public static const SEARCHTYPE_CATEGORIES:int = 21;
      
      public static const SEARCHTYPE_RECOMMENDED_ROOMS:int = 22;
      
      public static const _SafeStr_10720:int = 23;
      
      private static const TAB_NAMES:Dictionary = new Dictionary();
      
      TAB_NAMES["popular"] = 2;
      TAB_NAMES["official"] = 4;
      TAB_NAMES["me"] = 3;
      TAB_NAMES["events"] = 1;
      TAB_NAMES["search"] = 5;
      TAB_NAMES["categories"] = 6;
      
      private var _SafeStr_7189:Array;
      
      private var _navigator:HabboNavigator;
      
      public function Tabs(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_7189 = [];
         _SafeStr_7189.push(new Tab(_navigator,1,16,new EventsTabPageDecorator(_navigator),1));
         _SafeStr_7189.push(new Tab(_navigator,6,21,new CategoriesTabPageDecorator(_navigator),5));
         _SafeStr_7189.push(new Tab(_navigator,2,1,new RoomsTabPageDecorator(_navigator),1));
         _SafeStr_7189.push(new Tab(_navigator,4,11,new OfficialTabPageDecorator(_navigator),4));
         _SafeStr_7189.push(new Tab(_navigator,3,5,new MyRoomsTabPageDecorator(_navigator),1));
         _SafeStr_7189.push(new Tab(_navigator,5,8,new SearchTabPageDecorator(_navigator),2));
         setSelectedTab(1);
      }
      
      public static function tabIdFromName(param1:String, param2:int) : int
      {
         return param1 in TAB_NAMES ? TAB_NAMES[param1] : param2;
      }
      
      public function onFrontPage() : Boolean
      {
         return this.getSelected().id == 4;
      }
      
      public function get tabs() : Array
      {
         return _SafeStr_7189;
      }
      
      public function setSelectedTab(param1:int) : void
      {
         var _loc2_:Tab = getTab(param1);
         if(_loc2_ != null)
         {
            this.clearSelected();
            _loc2_.selected = true;
         }
      }
      
      public function getSelected() : Tab
      {
         for each(var _loc1_ in _SafeStr_7189)
         {
            if(_loc1_.selected)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function clearSelected() : void
      {
         for each(var _loc1_ in _SafeStr_7189)
         {
            _loc1_.selected = false;
         }
      }
      
      public function getTab(param1:int) : Tab
      {
         for each(var _loc2_ in _SafeStr_7189)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_10301 = "_-9G"
 * @identifier _SafeStr_10396 = "_-sb"
 * @identifier _SafeStr_10720 = "_-f1X"
 * @identifier _SafeStr_10730 = "_-M1d"
 * @identifier _SafeStr_10777 = "_-W1d"
 * @identifier _SafeStr_10970 = "_-z12"
 */
