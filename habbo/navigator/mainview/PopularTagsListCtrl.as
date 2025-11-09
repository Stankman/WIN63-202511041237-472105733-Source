package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_2097;
   import com.sulake.core.window.*;
   import com.sulake.core.window.components.*;
   import com.sulake.core.window.enum.*;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.*;
   
   public class PopularTagsListCtrl implements IViewCtrl
   {
      
      private var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_10527:int;
      
      private var _SafeStr_7802:TagRenderer;
      
      public function PopularTagsListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_7802 = new TagRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7802)
         {
            _SafeStr_7802.dispose();
            _SafeStr_7802 = null;
         }
      }
      
      public function set content(param1:_SafeCls_5986) : void
      {
         _content = param1;
         _SafeStr_2134 = _content ? IItemListWindow(_content.findChildByName("item_list")) : null;
      }
      
      public function get content() : _SafeCls_5986
      {
         return _content;
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_2097 = null;
         _SafeStr_7802.useHashTags = true;
         var _loc4_:Array = _navigator.data.popularTags.tags;
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemAt(0));
         if(_loc2_ == null)
         {
            _loc2_ = _SafeCls_5986(_navigator.getXmlWindow("grs_popular_tag_row"));
            _SafeStr_2134.addListItem(_loc2_);
         }
         Util.hideChildren(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < _navigator.data.popularTags.tags.length)
         {
            _loc1_ = _navigator.data.popularTags.tags[_loc3_];
            _SafeStr_7802.refreshTag(_loc2_,_loc3_,_loc1_.tagName);
            _loc3_++;
         }
         Util.layoutChildrenInArea(_loc2_,_loc2_.width,18,3);
         _loc2_.height = Util.getLowestPoint(_loc2_);
         _content.findChildByName("no_tags_found").visible = _loc4_.length < 1;
      }
      
      private function refreshTagName(param1:_SafeCls_5986, param2:_SafeCls_2097) : void
      {
         var _loc4_:ITextWindow = ITextWindow(param1.findChildByName("txt"));
         if(param2 == null)
         {
            return;
         }
         _loc4_.visible = true;
         _loc4_.text = param2.tagName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2097 = "_-A2c"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7802 = "_-oK"
 * @identifier _SafeStr_10527 = "_-31q"
 */
