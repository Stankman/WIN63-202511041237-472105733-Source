package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class ChatHistoryScrollBar
   {
      
      public static const RIGHT_MARGIN:int = 0;
      
      private var _SafeStr_6847:ChatHistoryScrollView;
      
      private var _displayObject:Sprite;
      
      private var _background:Sprite;
      
      private var _SafeStr_7072:Sprite;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_10038:int;
      
      private var _SafeStr_6965:Stage;
      
      public function ChatHistoryScrollBar(param1:ChatHistoryScrollView, param2:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6847 = param1;
         _SafeStr_7072 = HabboFreeFlowChat.create9SliceSprite(new Rectangle(2,2,1,1),param2.assets.getAssetByName("scrollbar_thumb").content as BitmapData);
         _SafeStr_7072.x = 2;
         _SafeStr_7072.y = 2;
         _background = HabboFreeFlowChat.create9SliceSprite(new Rectangle(2,2,5,5),param2.assets.getAssetByName("scrollbar_back").content as BitmapData);
         _displayObject = new Sprite();
         _displayObject.addChild(_background);
         _displayObject.addChild(_SafeStr_7072);
         _SafeStr_7072.addEventListener("addedToStage",onAddedToStage);
         _SafeStr_7072.addEventListener("removedFromStage",onRemovedFromStage);
         _SafeStr_7072.addEventListener("mouseDown",mouseDownEventHandler);
      }
      
      public function set height(param1:int) : void
      {
         _background.height = param1;
         updateThumbTrack();
      }
      
      public function get displayObject() : Sprite
      {
         return _displayObject;
      }
      
      public function updateThumbTrack() : void
      {
         var _loc1_:int = _SafeStr_6847.topY + (_SafeStr_6847.viewPort.height - _background.height);
         _SafeStr_7072.height = Math.min(_background.height - 4,Math.max(5,int((_background.height - 4) * (_background.height / _SafeStr_6847.bufferHeight))));
         _SafeStr_7072.y = Math.min(_background.height - 2 - _SafeStr_7072.height,Math.max(2,int((_background.height - 4) * (Math.max(1,_loc1_) / _SafeStr_6847.bufferHeight) - _SafeStr_7072.height / 2)));
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         _SafeStr_6965 = _SafeStr_7072.stage;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         _SafeStr_6965 = null;
      }
      
      private function mouseDownEventHandler(param1:Event) : void
      {
         _SafeStr_9117 = MouseEvent(param1).stageY;
         _SafeStr_10038 = _SafeStr_6847.topY;
         _SafeStr_6965.addEventListener("mouseUp",mouseDragEventHandler);
         _SafeStr_6965.addEventListener("mouseMove",mouseDragEventHandler);
         param1.stopImmediatePropagation();
      }
      
      private function mouseDragEventHandler(param1:Event) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:MouseEvent = MouseEvent(param1);
         switch(_loc3_.type)
         {
            case "mouseMove":
               _loc4_ = _SafeStr_6847.bufferHeight / _background.height;
               _loc2_ = (_loc3_.stageY - _SafeStr_9117) * _loc4_;
               _SafeStr_6847.topY = _SafeStr_10038 + _loc2_;
               break;
            case "mouseUp":
               endScroll();
         }
         param1.stopImmediatePropagation();
      }
      
      public function endScroll() : void
      {
         if(_SafeStr_6965)
         {
            _SafeStr_6965.removeEventListener("mouseUp",mouseDragEventHandler);
            _SafeStr_6965.removeEventListener("mouseMove",mouseDragEventHandler);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6847 = "_-r10"
 * @identifier _SafeStr_6965 = "_-E2Q"
 * @identifier _SafeStr_7072 = "_-H2M"
 * @identifier _SafeStr_9117 = "_-zt"
 * @identifier _SafeStr_10038 = "_-iV"
 */
