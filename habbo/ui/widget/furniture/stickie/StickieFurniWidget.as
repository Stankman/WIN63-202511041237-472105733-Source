package com.sulake.habbo.ui.widget.furniture.stickie
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetStickieDataUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetStickieSendUpdateMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class StickieFurniWidget extends RoomWidgetBase
   {
      
      private static const FIELD_MAX_LINES:int = 14;
      
      private static const FIELD_MAX_CHARS:int = 500;
      
      private static const _SafeStr_10378:Number = 100;
      
      private static const _SafeStr_10331:Number = 100;
      
      private var _window:_SafeCls_5986;
      
      protected var _SafeStr_2599:int = -1;
      
      protected var _SafeStr_8574:String;
      
      protected var _text:String;
      
      protected var _SafeStr_3666:String;
      
      protected var _SafeStr_2452:Boolean;
      
      private var _SafeStr_9357:BitmapData;
      
      protected var _windowName:String = "stickieui_container";
      
      public function StickieFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      protected function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hideInterface();
         if(_SafeStr_9357)
         {
            _SafeStr_9357.dispose();
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWSDUE_STICKIE_DATA",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWSDUE_STICKIE_DATA",onObjectUpdate);
      }
      
      protected function onObjectUpdate(param1:RoomWidgetStickieDataUpdateEvent) : void
      {
         hideInterface(false);
         _SafeStr_2599 = param1.objectId;
         _SafeStr_8574 = param1.objectType;
         _text = param1.text;
         _SafeStr_3666 = param1.colorHex;
         _SafeStr_2452 = param1.controller;
         showInterface();
      }
      
      protected function showInterface() : void
      {
         var _loc7_:ITextFieldWindow = null;
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         var _loc2_:_SafeCls_6139 = null;
         var _loc6_:String = null;
         if(_SafeStr_2599 == -1)
         {
            return;
         }
         var _loc5_:IAsset = assets.getAssetByName("stickie");
         if(_loc5_ == null)
         {
            return;
         }
         var _loc1_:XmlAsset = XmlAsset(_loc5_);
         if(_loc1_ == null)
         {
            return;
         }
         if(_window == null)
         {
            _window = windowManager.createWindow(_windowName,"",4,0,0x020000 | 1,new Rectangle(100,100,2,2),null,0) as _SafeCls_5986;
            _window.buildFromXML(XML(_loc1_.content));
         }
         _loc7_ = _window.findChildByName("text") as ITextFieldWindow;
         if(_loc7_ != null)
         {
            _loc7_.text = _text;
            _loc7_.addEventListener("WE_CHANGE",onTextWindowEvent);
         }
         _loc2_ = _window.findChildByTag("bg") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc6_ = _SafeStr_8574.replace("post_it","stickie");
            if(assets.hasAsset(_loc6_) && assets.getAssetByName(_loc6_) is BitmapDataAsset)
            {
               _loc4_ = assets.getAssetByName(_loc6_) as BitmapDataAsset;
            }
            else
            {
               _loc4_ = assets.getAssetByName("stickie_blanco") as BitmapDataAsset;
               _loc2_.color = uint("0xFF" + _SafeStr_3666);
            }
            _loc3_ = _loc4_.content as BitmapData;
            if(_SafeStr_9357)
            {
               _loc3_ = _SafeStr_9357;
            }
            _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
            _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
         }
         _loc2_ = _window.findChildByTag("close_button") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc4_ = assets.getAssetByName("stickie_close") as BitmapDataAsset;
            _loc3_ = _loc4_.content as BitmapData;
            _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
            _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            _loc2_.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc2_ = _window.findChildByTag("delete_button") as _SafeCls_6139;
         if(_loc2_ != null && _SafeStr_2452)
         {
            _loc4_ = assets.getAssetByName("stickie_remove") as BitmapDataAsset;
            _loc3_ = _loc4_.content as BitmapData;
            _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
            _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            _loc2_.addEventListener("WME_CLICK",onMouseEvent);
         }
         setColorButtons(_SafeStr_2452 && _SafeStr_8574 == "post_it");
      }
      
      protected function hideInterface(param1:Boolean = true) : void
      {
         if(param1)
         {
            sendUpdate();
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2599 = -1;
         _text = null;
         _SafeStr_2452 = false;
      }
      
      private function setColorButtons(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         var _loc3_:int = 0;
         var _loc4_:Array = new Array("blue","purple","green","yellow");
         _loc3_ = 0;
         while(_loc3_ <= _loc4_.length)
         {
            _loc2_ = _window.findChildByName(_loc4_[_loc3_]);
            if(_loc2_ != null)
            {
               if(param1)
               {
                  _loc2_.visible = true;
                  _loc2_.addEventListener("WME_CLICK",onMouseEvent);
               }
               else
               {
                  _loc2_.visible = false;
               }
            }
            _loc3_++;
         }
      }
      
      protected function storeTextFromField() : Boolean
      {
         var _loc1_:ITextFieldWindow = _window.findChildByName("text") as ITextFieldWindow;
         if(_loc1_ == null)
         {
            return false;
         }
         if(_text == _loc1_.text)
         {
            return false;
         }
         _text = _loc1_.text;
         return true;
      }
      
      protected function sendUpdate() : void
      {
         var _loc1_:RoomWidgetStickieSendUpdateMessage = null;
         if(_SafeStr_2599 == -1)
         {
            return;
         }
         if(!storeTextFromField())
         {
            return;
         }
         if(messageListener != null)
         {
            _loc1_ = new RoomWidgetStickieSendUpdateMessage("RWSUM_STICKIE_SEND_UPDATE",_SafeStr_2599,_text,_SafeStr_3666);
            messageListener.processWidgetMessage(_loc1_);
         }
      }
      
      protected function sendSetColor(param1:uint) : void
      {
         if(_SafeStr_2599 == -1)
         {
            return;
         }
         storeTextFromField();
         var _loc2_:String = param1.toString(16).toUpperCase();
         if(_loc2_.length > 6)
         {
            _loc2_ = _loc2_.slice(_loc2_.length - 6,_loc2_.length);
         }
         if(_loc2_ == _SafeStr_3666)
         {
            return;
         }
         _SafeStr_3666 = _loc2_;
         if(messageListener != null)
         {
            var _loc3_:RoomWidgetStickieSendUpdateMessage = new RoomWidgetStickieSendUpdateMessage("RWSUM_STICKIE_SEND_UPDATE",_SafeStr_2599,_text,_SafeStr_3666);
            messageListener.processWidgetMessage(null);
         }
         showInterface();
      }
      
      protected function sendDelete() : void
      {
         var _loc1_:RoomWidgetStickieSendUpdateMessage = null;
         if(_SafeStr_2599 == -1)
         {
            return;
         }
         if(messageListener != null && _SafeStr_2452)
         {
            _loc1_ = new RoomWidgetStickieSendUpdateMessage("RWSUM_STICKIE_SEND_DELETE",_SafeStr_2599);
            messageListener.processWidgetMessage(_loc1_);
         }
      }
      
      private function onTextWindowEvent(param1:_SafeCls_5966) : void
      {
         var _loc2_:ITextFieldWindow = null;
         _loc2_ = _window.findChildByName("text") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.maxChars = 500;
         if(_loc2_.numLines < 14)
         {
            return;
         }
         _loc2_.text = _loc2_.text.slice(0,_loc2_.text.length - 1);
         _loc2_.maxChars = _loc2_.length;
      }
      
      protected function onMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "blue":
            case "purple":
            case "green":
            case "yellow":
               sendSetColor(_loc2_.color);
               break;
            case "close":
               hideInterface();
               break;
            case "delete":
               sendDelete();
               hideInterface(false);
         }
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
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3666 = "_-Pt"
 * @identifier _SafeStr_8574 = "_-QE"
 * @identifier _SafeStr_9357 = "_-r1G"
 * @identifier _SafeStr_10331 = "_-E3"
 * @identifier _SafeStr_10378 = "_-s1G"
 */
