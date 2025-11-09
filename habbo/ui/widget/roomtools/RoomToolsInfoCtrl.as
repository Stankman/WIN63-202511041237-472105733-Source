package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.motion.Callback;
   import com.sulake.core.window.motion.EaseOut;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.core.window.motion.MoveTo;
   import com.sulake.core.window.motion.Queue;
   import com.sulake.core.window.motion._SafeCls_6228;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Point;
   
   public class RoomToolsInfoCtrl extends RoomToolsCtrlBase
   {
      
      private static const MARGIN:int = 12;
      
      private static const TAG_COLOR:uint = 1800619;
      
      private static const TAG_COLOR_HOVER:uint = 4696294;
      
      private var _SafeStr_7943:Array;
      
      private var _SafeStr_7008:Motion;
      
      public function RoomToolsInfoCtrl(param1:RoomToolsWidget, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
         _SafeStr_7943 = [];
      }
      
      public function showRoomInfo(param1:Boolean, param2:String, param3:String, param4:Array) : void
      {
         if(!_window)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_assets.getAssetByName("room_tools_info_xml").content as XML) as _SafeCls_5986;
            _window.procedure = onWindowEvent;
            _window.addEventListener("WME_OVER",onWindowEvent);
            _window.addEventListener("WME_OUT",onWindowEvent);
         }
         updatePosition();
         _window.findChildByName("room_name").caption = param2;
         _window.findChildByName("room_owner").caption = param3;
         if(param4 == null)
         {
            return;
         }
         _SafeStr_7943 = param4;
         _window.findChildByName("tag1_border").visible = param4.length >= 1;
         _window.findChildByName("tag2_border").visible = param4.length >= 2;
         if(param4.length >= 1)
         {
            _window.findChildByName("tag1").caption = "#" + trimTag(param4[0]);
         }
         if(param4.length >= 2)
         {
            _window.findChildByName("tag2").caption = "#" + trimTag(param4[1]);
         }
         setCollapsed(false);
      }
      
      public function updatePosition() : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:int = (_SafeStr_6696 ? -_window.width : 0) + _SafeStr_6541.getRoomToolbarRight() + 12;
         var _loc1_:int = _window.desktop.height - 55 - _window.height;
         var _loc3_:int = _SafeStr_6541.getChatInputY();
         if(_loc3_ < _loc1_ + _window.height)
         {
            _loc1_ = _loc3_ - _window.height - 12;
         }
         _window.position = new Point(_loc2_,_loc1_);
      }
      
      public function hide() : void
      {
         cancelCurrentMotion();
         _SafeStr_6696 = true;
         updatePosition();
         if(_window && _window.visible)
         {
            _window.visible = false;
         }
      }
      
      override public function setCollapsed(param1:Boolean) : void
      {
         if(_SafeStr_6696 == param1)
         {
            return;
         }
         _SafeStr_6696 = param1;
         if(!_SafeStr_6696)
         {
            collapseAfterDelay();
         }
         if(!_window)
         {
            return;
         }
         _window.visible = true;
         var _loc2_:int = (_SafeStr_6696 ? -_window.width : 0) + _SafeStr_6541.getRoomToolbarRight() + 12;
         cancelCurrentMotion();
         if(_SafeStr_6696)
         {
            _SafeStr_7008 = new Queue(new EaseOut(new MoveTo(_window,100,_loc2_,_window.y),1),new Callback(motionComplete));
         }
         else
         {
            _SafeStr_7008 = new Queue(new EaseOut(new MoveTo(_window,100,_loc2_,_window.y),1),new Callback(motionComplete));
         }
         _SafeCls_6228.runMotion(_SafeStr_7008);
      }
      
      public function setToolbarCollapsed(param1:Boolean) : void
      {
         if(!_window)
         {
            return;
         }
         setCollapsed(param1);
         cancelCurrentMotion();
         _SafeStr_7008 = new EaseOut(new MoveTo(_window,100,_SafeStr_6541.getRoomToolbarRight() + 12,_window.y),1);
         _SafeCls_6228.runMotion(_SafeStr_7008);
      }
      
      private function cancelCurrentMotion() : void
      {
         if(_SafeStr_7008 != null)
         {
            _SafeCls_6228.removeMotion(_SafeStr_7008);
            _SafeStr_7008 = null;
         }
      }
      
      private function motionComplete(param1:Motion) : void
      {
         _SafeStr_7008 = null;
         if(_SafeStr_6696 && _window)
         {
            _window.visible = false;
         }
      }
      
      private function trimTag(param1:String) : String
      {
         var _loc2_:* = param1;
         if(_loc2_.length > 16)
         {
            _loc2_ = _loc2_.substr(0,16) + "...";
         }
         return _loc2_;
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:ITextWindow = null;
         var _loc3_:String = null;
         if(param1.type == "WE_PARENT_RESIZED")
         {
            return updatePosition();
         }
         switch(param1.type)
         {
            case "WME_CLICK":
               setCollapsed(true);
               break;
            case "WME_OVER":
               cancelWindowCollapse();
               break;
            case "WME_OUT":
               collapseIfPending();
         }
         if(param1 as WindowMouseEvent == null)
         {
            return;
         }
         if(param2.name == "tag1_region")
         {
            _loc4_ = _window.findChildByName("tag1") as ITextWindow;
            _loc3_ = _SafeStr_7943[0] == null ? "" : _SafeStr_7943[0];
         }
         if(param2.name == "tag2_region")
         {
            _loc4_ = _window.findChildByName("tag2") as ITextWindow;
            _loc3_ = _SafeStr_7943[1] == null ? "" : _SafeStr_7943[1];
         }
         if(_loc4_ != null)
         {
            switch(param1.type)
            {
               case "WME_HOVERING":
               case "WME_OVER":
                  _loc4_.textColor = 4696294;
                  break;
               case "WME_OUT":
                  _loc4_.textColor = 1800619;
                  break;
               case "WME_CLICK":
                  handler.navigator.performTagSearch(_loc3_);
            }
         }
      }
      
      public function get right() : int
      {
         return _window ? _window.width + _window.x : 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6228 = "_-W1e"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6696 = "_-M2P"
 * @identifier _SafeStr_7008 = "_-mc"
 * @identifier _SafeStr_7943 = "_-hK"
 */
