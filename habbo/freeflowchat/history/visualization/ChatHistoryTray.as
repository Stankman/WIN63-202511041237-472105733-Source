package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class ChatHistoryTray implements _SafeCls_47, _SafeCls_75
   {
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_6965:Stage;
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_6847:ChatHistoryScrollView;
      
      private var _tab:Sprite;
      
      private var _SafeStr_6878:Bitmap;
      
      private var _SafeStr_6685:Bitmap;
      
      private var _bg:Bitmap;
      
      private var _openedWidth:int;
      
      private var _flagUpdateDisableRoomMouseEvents:Boolean = false;
      
      public function ChatHistoryTray(param1:HabboFreeFlowChat, param2:ChatHistoryScrollView)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6847 = param2;
         _rootDisplayObject = new Sprite();
         _SafeStr_6878 = new Bitmap();
         _SafeStr_6878.bitmapData = BitmapData(_SafeStr_6578.assets.getAssetByName("tray_bar").content);
         _SafeStr_6878.width = _SafeStr_6878.bitmapData.width;
         _SafeStr_6878.height = 0;
         _SafeStr_6878.scaleX = 1;
         _SafeStr_6878.x = -_SafeStr_6878.bitmapData.width;
         _SafeStr_6685 = new Bitmap();
         _SafeStr_6685.bitmapData = BitmapData(_SafeStr_6578.assets.getAssetByName("tray_handle_open").content);
         _SafeStr_6685.scaleX = 1;
         _SafeStr_6685.scaleY = 1;
         _SafeStr_6685.x = -0;
         _SafeStr_6685.y = 350;
         _SafeStr_6685.visible = false;
         _tab = new Sprite();
         _tab.scaleX = 1;
         _tab.scaleY = 1;
         _tab.visible = true;
         _tab.addChild(_SafeStr_6878);
         _tab.addChild(_SafeStr_6685);
         _rootDisplayObject.addChild(_tab);
         _bg = new Bitmap();
         _bg.bitmapData = new BitmapData(1,1,true,2720277278);
         _bg.width = 0;
         _bg.height = 0;
         _rootDisplayObject.addChild(_bg);
         _rootDisplayObject.addEventListener("addedToStage",onAddedToStage);
         _openedWidth = 350 + 62 + 1;
      }
      
      public function dispose() : void
      {
         _SafeStr_6578.disableRoomMouseEventsLeftOfX(0);
         if(_rootDisplayObject)
         {
            _SafeStr_6847.deactivateScrolling();
            if(_SafeStr_6965)
            {
               _SafeStr_6965.removeEventListener("mouseDown",stageMouseClickedEventHandler);
            }
         }
         _rootDisplayObject = null;
      }
      
      public function get disposed() : Boolean
      {
         return _rootDisplayObject == null;
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function resize(param1:int, param2:int) : void
      {
         _tab.height = param2 - 50;
         _SafeStr_6878.height = param2 - 50;
         _bg.height = param2 - 50;
         _tab.scaleY = 1;
         _SafeStr_6685.scaleY = 1;
         _SafeStr_6685.y = param2 - 215;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         resize(_rootDisplayObject.stage.stageWidth,_rootDisplayObject.stage.stageHeight);
         _rootDisplayObject.stage.addEventListener("click",stageMouseClickedEventHandler);
         _SafeStr_6965 = _rootDisplayObject.stage;
      }
      
      public function toggleHistoryVisibility() : void
      {
         if(_SafeStr_6847.isActive)
         {
            _SafeStr_6847.deactivateScrolling();
            _rootDisplayObject.removeChild(_SafeStr_6847.rootDisplayObject);
            _SafeStr_6847.deactivateView();
            _bg.width = 0;
            _SafeStr_6878.x = -_SafeStr_6878.bitmapData.width;
            _SafeStr_6685.x = -0;
            _SafeStr_6685.visible = false;
            _SafeStr_6847.viewWidth = 0;
            _SafeStr_6685.bitmapData = BitmapData(_SafeStr_6578.assets.getAssetByName("tray_handle_open").content);
         }
         else
         {
            _rootDisplayObject.addChild(_SafeStr_6847.rootDisplayObject);
            _SafeStr_6847.scrollToBottom();
            _SafeStr_6847.activateScrolling();
            _SafeStr_6847.activateView();
            _bg.width = _openedWidth;
            _SafeStr_6878.x = _openedWidth;
            _SafeStr_6685.visible = true;
            _SafeStr_6685.x = _openedWidth - 0 + _SafeStr_6878.bitmapData.width;
            _SafeStr_6847.viewWidth = _openedWidth;
            _SafeStr_6685.bitmapData = BitmapData(_SafeStr_6578.assets.getAssetByName("tray_handle_close").content);
         }
         _flagUpdateDisableRoomMouseEvents = true;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_6847.isActive && !param1 || !_SafeStr_6847.isActive && param1)
         {
            toggleHistoryVisibility();
         }
      }
      
      private function stageMouseClickedEventHandler(param1:Event) : void
      {
         if(!_rootDisplayObject || !_rootDisplayObject.stage)
         {
            return;
         }
         var _loc2_:MouseEvent = MouseEvent(param1);
         if(_SafeStr_6847.isActive && _SafeStr_6685.x <= _loc2_.stageX && _loc2_.stageX <= _SafeStr_6685.x + _SafeStr_6685.width && _SafeStr_6685.y <= _loc2_.stageY && _loc2_.stageY <= _SafeStr_6685.y + _SafeStr_6685.height)
         {
            toggleHistoryVisibility();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_flagUpdateDisableRoomMouseEvents && param1 > 20)
         {
            _SafeStr_6578.disableRoomMouseEventsLeftOfX(!_SafeStr_6847.isActive ? 0 : _openedWidth + _SafeStr_6878.bitmapData.width);
            _flagUpdateDisableRoomMouseEvents = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6685 = "_-J1z"
 * @identifier _SafeStr_6847 = "_-r10"
 * @identifier _SafeStr_6878 = "_-S1X"
 * @identifier _SafeStr_6965 = "_-E2Q"
 */
