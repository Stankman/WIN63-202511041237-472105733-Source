package com.sulake.habbo.friendlist
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class FriendListView
   {
      
      private static const MIN_LEFT_MARGIN:int = 110;
      
      private static const _SafeStr_10429:int = 1;
      
      private static const DEFAULT_LOCATION:Point = new Point(110,50);
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_9166:FriendListTabsView;
      
      private var _SafeStr_6552:_SafeCls_6138;
      
      private var _SafeStr_9641:_SafeCls_5986;
      
      private var _footer:_SafeCls_5986;
      
      private var _SafeStr_9021:ITextWindow;
      
      private var _SafeStr_7703:int = -1;
      
      private var _lastWindowWidth:int = -1;
      
      private var _ignoreResizeEvents:Boolean;
      
      public function FriendListView(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
         _SafeStr_9166 = new FriendListTabsView(_friendList);
      }
      
      public function openFriendList() : void
      {
         if(_SafeStr_6552 == null)
         {
            prepare();
            _SafeStr_6552.position = DEFAULT_LOCATION;
         }
         else
         {
            _SafeStr_6552.visible = true;
            _SafeStr_6552.activate();
         }
      }
      
      public function showInfo(param1:_SafeCls_5966, param2:String) : void
      {
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.type == "WME_OUT")
         {
            _SafeStr_9021.text = "";
         }
         else if(_loc3_.type == "WME_OVER")
         {
            _SafeStr_9021.text = param2;
         }
      }
      
      public function refresh(param1:String) : void
      {
         if(this._SafeStr_6552 == null)
         {
            return;
         }
         _SafeStr_9166.refresh(param1);
         refreshWindowSize();
      }
      
      public function close() : void
      {
         if(this._SafeStr_6552 != null)
         {
            this._SafeStr_6552.visible = false;
         }
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_6552 && _SafeStr_6552.visible;
      }
      
      private function prepare() : void
      {
         _SafeStr_6552 = _SafeCls_6138(_friendList.getXmlWindow("main_window"));
         _SafeStr_6552.findChildByTag("close").procedure = onWindowClose;
         _SafeStr_9641 = _SafeCls_5986(_SafeStr_6552.content.findChildByName("main_content"));
         _footer = _SafeCls_5986(_SafeStr_6552.content.findChildByName("footer"));
         _SafeStr_9166.prepare(_SafeStr_9641);
         _SafeStr_6552.procedure = onWindow;
         _SafeStr_6552.content.setParamFlag(3072,false);
         _SafeStr_6552.content.setParamFlag(0,true);
         _SafeStr_6552.header.setParamFlag(192,false);
         _SafeStr_6552.header.setParamFlag(0,true);
         _SafeStr_6552.content.setParamFlag(192,false);
         _SafeStr_6552.content.setParamFlag(0,true);
         var _loc1_:Boolean = _friendList.getBoolean("friendship.category.management.enabled");
         if(_loc1_ && _friendList.getInteger("spaweb",0) != 1)
         {
            _SafeStr_6552.findChildByName("open_edit_ctgs_but").procedure = onEditCategoriesButtonClick;
         }
         else
         {
            _SafeStr_6552.findChildByName("open_edit_ctgs_but").visible = false;
         }
         _SafeStr_9021 = ITextWindow(_SafeStr_6552.findChildByName("info_text"));
         _SafeStr_9021.text = "";
         _friendList.refreshButton(_SafeStr_6552,"open_edit_ctgs",true,null,0);
         refresh("prepare");
         _SafeStr_6552.height = 350;
         _SafeStr_6552.width = 230;
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Close window");
         _SafeStr_6552.visible = false;
         _friendList.trackFriendListEvent("HABBO_FRIENDLIST_TRACKING_EVENT_CLOSED");
         _friendList.categories.view.refreshed();
      }
      
      private function onWindow(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_RELOCATE" || param1.type == "WE_RESIZED")
         {
            _friendList.categories.view.refreshed();
         }
         if(param1.type != "WE_RESIZED" || param2 != _SafeStr_6552)
         {
            return;
         }
         if(this._ignoreResizeEvents)
         {
            return;
         }
         var _loc3_:int = _SafeStr_7703 == -1 ? 0 : _SafeStr_6552.height - _SafeStr_7703;
         var _loc4_:int = _lastWindowWidth == -1 ? 0 : _SafeStr_6552.width - _lastWindowWidth;
         _friendList.tabs.tabContentHeight = Math.max(100,_friendList.tabs.tabContentHeight + _loc3_);
         _friendList.tabs.windowWidth = Math.max(147,_friendList.tabs.windowWidth + _loc4_);
         refresh("resize: " + _loc3_);
      }
      
      private function refreshWindowSize() : void
      {
         this._ignoreResizeEvents = true;
         _footer.visible = false;
         _footer.y = Util.getLowestPoint(_SafeStr_6552.content);
         _footer.width = _friendList.tabs.windowWidth;
         _footer.visible = true;
         _SafeStr_6552.content.height = Util.getLowestPoint(_SafeStr_6552.content);
         _SafeStr_6552.content.width = _friendList.tabs.windowWidth - 10;
         _SafeStr_6552.header.width = _friendList.tabs.windowWidth - 10;
         _SafeStr_6552.height = _SafeStr_6552.content.height + 30;
         _SafeStr_6552.width = _friendList.tabs.windowWidth;
         this._ignoreResizeEvents = false;
         _SafeStr_6552.scaler.setParamFlag(12288,false);
         _SafeStr_6552.scaler.setParamFlag(12288,this._friendList.tabs.findSelectedTab() != null);
         _SafeStr_6552.scaler.setParamFlag(192,false);
         _SafeStr_6552.scaler.setParamFlag(3072,false);
         _SafeStr_6552.scaler.x = _SafeStr_6552.width - _SafeStr_6552.scaler.width;
         _SafeStr_6552.scaler.y = _SafeStr_6552.height - _SafeStr_6552.scaler.height;
         _SafeStr_7703 = _SafeStr_6552.height;
         _lastWindowWidth = _SafeStr_6552.width;
         _SafeCls_48.log("RESIZED: " + _friendList.tabs.windowWidth);
      }
      
      private function onEditCategoriesButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.preferences}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Edit categories clicked");
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         _friendList.openHabboWebPage("link.format.friendlist.pref",new Dictionary(),_loc3_.stageX,_loc3_.stageY);
      }
      
      public function get mainWindow() : _SafeCls_5986
      {
         return _SafeStr_6552;
      }
      
      public function alignBottomLeftTo(param1:Point) : void
      {
         var _loc2_:Point = param1.clone();
         _loc2_.y -= _SafeStr_6552.height;
         var _loc3_:int = int(_friendList.windowManager.getWindowContext(1).getDesktopWindow().width);
         _loc2_.x = Math.min(_loc3_ - _SafeStr_6552.width,_loc2_.x);
         _loc2_.x = Math.max(110,_loc2_.x);
         _SafeStr_6552.position = _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_7703 = "_-w1D"
 * @identifier _SafeStr_9021 = "_-tl"
 * @identifier _SafeStr_9166 = "_-O1e"
 * @identifier _SafeStr_9641 = "_-u"
 * @identifier _SafeStr_10429 = "_-x1N"
 */
