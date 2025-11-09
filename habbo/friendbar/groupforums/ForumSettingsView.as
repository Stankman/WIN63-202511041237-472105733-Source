package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_2081;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class ForumSettingsView
   {
      
      private static const _SafeStr_10855:Number = 0.5;
      
      private var _SafeStr_2452:GroupForumController;
      
      private var _SafeStr_6663:GroupForumView;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8592:ISelectorWindow;
      
      private var _SafeStr_8303:ISelectorWindow;
      
      private var _SafeStr_8062:ISelectorWindow;
      
      private var _SafeStr_8386:ISelectorWindow;
      
      private var _SafeStr_2784:_SafeCls_2081;
      
      private var _SafeStr_3799:int;
      
      private var _SafeStr_3757:int;
      
      private var _SafeStr_3749:int;
      
      private var _SafeStr_3784:int;
      
      public function ForumSettingsView(param1:GroupForumView, param2:int, param3:int, param4:_SafeCls_2081)
      {
         super();
         _SafeStr_6663 = param1;
         _SafeStr_2452 = _SafeStr_6663.controller;
         _SafeStr_2784 = param4;
         _window = _SafeCls_6138(_SafeStr_2452.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_forum_settings_xml())));
         _window.x = param2;
         var _loc5_:int = int(_SafeStr_2452.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc5_)
         {
            _window.x = _loc5_ - _window.width;
         }
         _window.y = param3;
         initControls();
      }
      
      private static function setSelectorState(param1:ISelectorWindow, param2:int, param3:int) : int
      {
         var _loc5_:* = 0;
         var _loc6_:ISelectableWindow = null;
         var _loc4_:_SafeCls_5959 = null;
         if(param3 < param2)
         {
            param3 = param2;
         }
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc6_ = param1.getSelectableByName(String(_loc5_));
            if(_loc6_ != null)
            {
               _loc6_.disable();
               _loc6_.blend = 0.5;
               _loc4_ = _SafeCls_5986(param1.parent).findChildByName("label" + _loc5_);
               if(_loc4_ != null)
               {
                  _loc4_.blend = 0.5;
               }
            }
            _loc5_++;
         }
         _loc5_ = param2;
         while(_loc5_ < 4)
         {
            _loc6_ = param1.getSelectableByName(String(_loc5_));
            if(_loc6_ != null)
            {
               _loc6_.enable();
               _loc6_.blend = 1;
               _loc4_ = _SafeCls_5986(param1.parent).findChildByName("label" + _loc5_);
               if(_loc4_ != null)
               {
                  _loc4_.blend = 1;
               }
               if(_loc5_ == param3)
               {
                  param1.setSelected(_loc6_);
               }
            }
            _loc5_++;
         }
         return param3;
      }
      
      private static function getSelectorState(param1:ISelectorWindow) : int
      {
         var _loc2_:ISelectableWindow = param1.getSelected();
         if(_loc2_ == null)
         {
            return 0;
         }
         return int(_loc2_.name);
      }
      
      public function focus(param1:_SafeCls_2081) : void
      {
         if(_SafeStr_2784 != param1)
         {
            _SafeStr_2784 = param1;
            initControls();
         }
         _window.activate();
      }
      
      private function initControls() : void
      {
         var _loc2_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_2784);
         _loc2_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc2_.addEventListener("WME_CLICK",onTopAreaClick);
         var _loc1_:_SafeCls_5959 = _window.findChildByName("cancel_btn");
         _loc1_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc1_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc3_:_SafeCls_5959 = _window.findChildByName("header_button_close");
         _loc3_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc3_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc4_:_SafeCls_5959 = _window.findChildByName("ok_btn");
         _loc4_.removeEventListener("WME_CLICK",onPostButtonClick);
         _loc4_.addEventListener("WME_CLICK",onPostButtonClick);
         _SafeStr_8592 = ISelectorWindow(_window.findChildByName("read_selector"));
         _SafeStr_8592.addEventListener("WME_OVER",onReadSelectorHover);
         addSelectorListeners(_SafeStr_8592);
         _SafeStr_8303 = ISelectorWindow(_window.findChildByName("post_message_selector"));
         _SafeStr_8303.addEventListener("WME_OVER",onPostMessageSelectorHover);
         addSelectorListeners(_SafeStr_8303);
         _SafeStr_8062 = ISelectorWindow(_window.findChildByName("post_thread_selector"));
         _SafeStr_8062.addEventListener("WME_OVER",onPostThreadSelectorHover);
         addSelectorListeners(_SafeStr_8062);
         _SafeStr_8386 = ISelectorWindow(_window.findChildByName("moderate_selector"));
         _SafeStr_8386.addEventListener("WME_OVER",onModerateSelectorHover);
         addSelectorListeners(_SafeStr_8386);
         _SafeStr_3799 = setSelectorState(_SafeStr_8592,0,_SafeStr_2784.readPermissions);
         _SafeStr_3757 = setSelectorState(_SafeStr_8303,_SafeStr_3799,_SafeStr_2784.postMessagePermissions);
         _SafeStr_3749 = setSelectorState(_SafeStr_8062,_SafeStr_3757,_SafeStr_2784.postThreadPermissions);
         _SafeStr_3784 = setSelectorState(_SafeStr_8386,2,_SafeStr_2784.moderatePermissions);
      }
      
      public function dispose() : void
      {
         _SafeStr_2452.forumSettingsView = null;
         _window.dispose();
         _window = null;
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.context.createLinkEvent("group/" + _SafeStr_2784.groupId);
      }
      
      private function onPostButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.updateForumSettings(_SafeStr_2784.groupId,_SafeStr_3799,_SafeStr_3757,_SafeStr_3749,_SafeStr_3784);
         dispose();
      }
      
      private function onCancelButtonClick(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function addSelectorListeners(param1:ISelectorWindow) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ISelectableWindow = null;
         _loc2_ = 0;
         while(_loc2_ < param1.numSelectables)
         {
            _loc3_ = param1.getSelectableAt(_loc2_);
            _loc3_.removeEventListener("WE_SELECTED",onSelectionChanged);
            _loc3_.addEventListener("WE_SELECTED",onSelectionChanged);
            _loc2_++;
         }
      }
      
      private function onSelectionChanged(param1:_SafeCls_5966) : void
      {
         _SafeStr_3799 = getSelectorState(_SafeStr_8592);
         _SafeStr_3757 = setSelectorState(_SafeStr_8303,_SafeStr_3799,getSelectorState(_SafeStr_8303));
         _SafeStr_3749 = setSelectorState(_SafeStr_8062,_SafeStr_3757,getSelectorState(_SafeStr_8062));
         _SafeStr_3784 = getSelectorState(_SafeStr_8386);
      }
      
      private function onReadSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.read.seen");
      }
      
      private function onPostMessageSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.post.seen");
      }
      
      private function onPostThreadSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.start.thread.seen");
      }
      
      private function onModerateSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.moderate.seen");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2081 = "_-92t"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2784 = "_-vS"
 * @identifier _SafeStr_3749 = "_-Dv"
 * @identifier _SafeStr_3757 = "_-g15"
 * @identifier _SafeStr_3784 = "_-G2w"
 * @identifier _SafeStr_3799 = "_-O1M"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_8062 = "_-626"
 * @identifier _SafeStr_8303 = "_-Q1Z"
 * @identifier _SafeStr_8386 = "_-iK"
 * @identifier _SafeStr_8592 = "_-O1q"
 * @identifier _SafeStr_10855 = "_-oo"
 */
