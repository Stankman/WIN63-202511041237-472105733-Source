package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_2080;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class ForumsListView
   {
      
      private var _SafeStr_2452:GroupForumController;
      
      private var _SafeStr_6663:GroupForumView;
      
      private var _SafeStr_2134:IScrollableListWindow;
      
      private var _SafeStr_9197:_SafeCls_5986;
      
      private var _forums:Array;
      
      public function ForumsListView(param1:GroupForumView, param2:IScrollableListWindow, param3:Array)
      {
         super();
         _SafeStr_6663 = param1;
         _SafeStr_2452 = _SafeStr_6663.controller;
         _SafeStr_2134 = param2;
         _SafeStr_9197 = _SafeStr_2452.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_forum_list_item_xml())) as _SafeCls_5986;
         _forums = param3;
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5986 = null;
         var _loc1_:_SafeCls_2080 = null;
         _SafeStr_2134.invalidate();
         _loc3_ = 0;
         while(_loc3_ < _forums.length)
         {
            _loc1_ = _forums[_loc3_];
            _loc2_ = _SafeStr_9197.clone() as _SafeCls_5986;
            _loc2_.name = "forum_" + _loc1_.groupId;
            updateListItem(_loc2_,_loc1_,_loc3_);
            _SafeStr_2134.addListItem(_loc2_);
            _loc3_++;
         }
         updateItemWidths();
      }
      
      private function updateListItem(param1:_SafeCls_5986, param2:_SafeCls_2080, param3:int) : void
      {
         var _loc5_:_SafeCls_5986 = param1 as _SafeCls_5986;
         _loc5_.color = (param3 + 1) % 2 ? 4293852927 : 4289914618;
         var _loc6_:int = param2.unreadMessages;
         var _loc9_:_SafeCls_5959 = _loc5_.findChildByName("texts_container");
         _loc9_.id = param2.groupId;
         var _loc8_:ITextWindow = _loc5_.findChildByName("header") as ITextWindow;
         _loc8_.bold = _loc6_ > 0;
         _loc8_.text = param2.name;
         _loc9_ = _loc5_.findChildByName("header_region");
         _loc9_.id = param2.groupId;
         _loc9_.removeEventListener("WME_CLICK",onOpenForum);
         _loc9_.addEventListener("WME_CLICK",onOpenForum);
         _loc9_ = _loc5_.findChildByName("details");
         _loc9_.caption = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.view.forum_details","","rating",param2.leaderboardScore,"last_author_id",param2.lastMessageAuthorId,"last_author_name",param2.lastMessageAuthorName,"update_time",_SafeStr_6663.getAsDaysHoursMinutes(param2.lastMessageTimeAsSecondsAgo));
         _loc9_ = _loc5_.findChildByName("unread_texts_container");
         _loc9_.id = param2.groupId;
         _loc9_ = _loc5_.findChildByName("unread_region");
         _loc9_.id = param2.groupId;
         _loc9_.removeEventListener("WME_CLICK",onOpenForum);
         _loc9_.addEventListener("WME_CLICK",onOpenForum);
         _loc8_ = _loc5_.findChildByName("messages1") as ITextWindow;
         _loc8_.bold = _loc6_ > 0;
         _loc8_.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.view.thread_details1","","total_messages",param2.totalMessages,"new_messages",_loc6_);
         _loc8_ = _loc5_.findChildByName("messages2") as ITextWindow;
         _loc8_.bold = _loc6_ > 0;
         _loc8_.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.view.thread_details2","","total_messages",param2.totalMessages,"new_messages",_loc6_);
         var _loc7_:_SafeCls_6062 = _SafeCls_6062(_loc5_.findChildByName("group_icon"));
         var _loc4_:_SafeCls_6241 = _loc7_.widget as _SafeCls_6241;
         _loc4_.badgeId = param2.icon;
         _loc4_.groupId = param2.groupId;
         _loc4_.type = "group";
      }
      
      public function updateItemWidths() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_2134.numListItems)
         {
            _SafeStr_2134.getListItemAt(_loc1_).width = _SafeStr_2134.scrollableWindow.width - 2;
            _loc1_++;
         }
      }
      
      private function onOpenForum(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.openGroupForum(param1.target.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2080 = "_-PT"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_9197 = "_-B2o"
 */
