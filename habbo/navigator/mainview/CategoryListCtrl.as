package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_2059;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.IViewCtrl;
   import com.sulake.habbo.navigator.UserCountRenderer;
   import com.sulake.habbo.navigator.Util;
   
   public class CategoryListCtrl implements IViewCtrl
   {
      
      private static const CATEGORY_SPACING:int = 5;
      
      private var _SafeStr_7903:UserCountRenderer;
      
      private var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_7239:IScrollbarWindow;
      
      public function CategoryListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_7903 = new UserCountRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7903)
         {
            _SafeStr_7903.dispose();
            _SafeStr_7903 = null;
         }
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc1_:_SafeCls_2059 = null;
         var _loc6_:Array = _navigator.data.allCategories;
         var _loc7_:_SafeCls_58 = _navigator.data.categoriesWithVisitorData.categoryToCurrentUserCountMap;
         var _loc8_:_SafeCls_58 = _navigator.data.categoriesWithVisitorData.categoryToMaxUserCountMap;
         var _loc9_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemAt(0));
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            _loc1_ = _loc6_[_loc4_];
            if(_loc1_.visible)
            {
               var _loc10_:_SafeCls_5986 = getCategoryContainer(_loc9_,_loc4_);
               if(_loc10_ == null)
               {
                  _loc10_ = createEntry(_loc4_);
                  _loc10_.id = _loc4_;
                  _loc9_.addChild(null);
               }
               var _loc2_:int = _loc7_.getValue(_loc1_.nodeId);
               var _loc5_:int = _loc8_.getValue(_loc1_.nodeId);
               refreshEntry(null,_loc1_,0,0);
               null.y = 0;
               var _loc3_:int = 0 + (null.height + 5);
               null.visible = true;
               _loc9_.height = Util.getLowestPoint(_loc9_) > 0 ? Util.getLowestPoint(_loc9_) + 5 : 0;
            }
            _loc4_++;
         }
         if(_SafeStr_7239 != null)
         {
            _SafeStr_7239.scrollV = 0;
            _SafeStr_7239.visible = true;
         }
      }
      
      public function refreshEntry(param1:_SafeCls_5986, param2:_SafeCls_2059, param3:int, param4:int) : void
      {
         param1.findChildByName("category_name_txt").caption = param2.visibleName;
         param1.findChildByName("arrow_right_icon").visible = true;
         _SafeStr_7903.refreshUserCount(param4,_SafeCls_5986(param1.findChildByName("enter_category_button")),param3,"${navigator.usercounttooltip.users}",297,35);
      }
      
      public function createEntry(param1:int) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_navigator.getXmlWindow("grs_category_selector"));
         setProcedureAndId(_loc2_,param1,"enter_category_button",onSelectCategory);
         _navigator.refreshButton(_loc2_,"navi_room_icon",true,null,0);
         return _loc2_;
      }
      
      private function onSelectCategory(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:_SafeCls_2059 = _navigator.data.allCategories[param2.id];
            _navigator.mainViewCtrl.startSearch(2,1,"" + null.nodeId);
         }
      }
      
      private function getCategoryContainer(param1:_SafeCls_5986, param2:int) : _SafeCls_5986
      {
         return _SafeCls_5986(param1.getChildByID(param2));
      }
      
      private function setProcedureAndId(param1:_SafeCls_5986, param2:int, param3:String, param4:Function) : void
      {
         param1.findChildByName(param3).procedure = param4;
         param1.findChildByName(param3).id = param2;
      }
      
      public function set content(param1:_SafeCls_5986) : void
      {
         _content = param1;
         _SafeStr_2134 = _content ? IItemListWindow(_content.findChildByName("item_list_category")) : null;
         _SafeStr_7239 = _content ? IScrollbarWindow(_content.findChildByName("scroller")) : null;
      }
      
      public function get content() : _SafeCls_5986
      {
         return _content;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7239 = "_-WG"
 * @identifier _SafeStr_7903 = "_-GJ"
 */
