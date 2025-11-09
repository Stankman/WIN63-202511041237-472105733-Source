package com.sulake.habbo.ui.widget.chatinput
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6168;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.freeflowchat.style._SafeCls_6107;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.chatinput.styleselector.ChatStyleSelector;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetChatTypingMessage;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.DisplayObject;
   import flash.display.InteractiveObject;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   
   public class RoomChatInputView
   {
      
      private static const MARGIN_H:int = 12;
      
      private static const CHAT_HELP_INTERNAL_CLIENT_LINK:String = "habbopages/chat/commands";
      
      private var _SafeStr_6541:RoomChatInputWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6555:ITextFieldWindow;
      
      private var _SafeStr_9302:_SafeCls_5959;
      
      private var _SafeStr_8316:_SafeCls_5959;
      
      private var _SafeStr_6890:_SafeCls_6168;
      
      private var _SafeStr_7694:IRegionWindow;
      
      private var _SafeStr_8450:Boolean = false;
      
      private var _SafeStr_6618:_SafeCls_5986;
      
      private var _SafeStr_9630:_SafeCls_5986;
      
      private var _chatModeIdShout:String;
      
      private var _SafeStr_8647:String;
      
      private var _SafeStr_10051:String;
      
      private var _SafeStr_8397:Boolean = false;
      
      private var _SafeStr_9487:TextFormat;
      
      private var _SafeStr_2764:Boolean = false;
      
      private var _SafeStr_8149:Boolean = false;
      
      private var _SafeStr_7093:Timer;
      
      private var _SafeStr_7159:Timer;
      
      private var _SafeStr_6796:Timer;
      
      private var _SafeStr_6921:String = "";
      
      private var _SafeStr_7069:Timer;
      
      private var _SafeStr_9180:Boolean = false;
      
      private var _SafeStr_6916:Timer;
      
      private var _SafeStr_9097:int = 0;
      
      private var _SafeStr_7509:Timer;
      
      private var _SafeStr_7327:ChatStyleSelector;
      
      public function RoomChatInputView(param1:RoomChatInputWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_8647 = param1.localizations.getLocalization("widgets.chatinput.mode.whisper",":tell");
         _chatModeIdShout = param1.localizations.getLocalization("widgets.chatinput.mode.shout",":shout");
         _SafeStr_10051 = param1.localizations.getLocalization("widgets.chatinput.mode.speak",":speak");
         _SafeStr_7093 = new Timer(1000,1);
         _SafeStr_7093.addEventListener("timerComplete",onTypingTimerComplete);
         _SafeStr_7159 = new Timer(10000,1);
         _SafeStr_7159.addEventListener("timerComplete",onIdleTimerComplete);
         _SafeStr_9180 = sessionDataManager.isNoob || sessionDataManager.isRealNoob;
         if(_SafeStr_9180)
         {
            var _loc3_:_SafeCls_53 = param1.handler.container.config;
            if(null.getProperty("nux.chat.reminder.shown") != "1")
            {
               var _loc2_:int = int(null.getInteger("nux.noob.chat.reminder.delay",240));
               _SafeStr_6796 = new Timer(0 * 1000,1);
               _SafeStr_6796.addEventListener("timerComplete",onNuxIdleTimerComplete);
               _SafeStr_6796.start();
            }
         }
         _SafeStr_9487 = new TextFormat(null,null,10066329,null,true,false);
         createWindow();
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_9180)
         {
            widget.windowManager.hideHint();
            widget.windowManager.unregisterHintWindow("nux_chat_reminder");
         }
         _SafeStr_6541 = null;
         if(_SafeStr_6555)
         {
            _SafeStr_6555.removeEventListener("WME_DOWN",windowMouseEventProcessor);
            _SafeStr_6555.removeEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
            _SafeStr_6555.removeEventListener("WKE_KEY_UP",keyUpHandler);
            _SafeStr_6555.removeEventListener("WE_CHANGE",onInputChanged);
            _SafeStr_6555.removeEventListener("WME_OVER",onInputHoverRegionMouseEvent);
            _SafeStr_6555.removeEventListener("WME_OUT",onInputHoverRegionMouseEvent);
            _SafeStr_6555 = null;
         }
         _SafeStr_9302 = null;
         _SafeStr_8316 = null;
         if(_SafeStr_6890)
         {
            _SafeStr_6890.removeEventListener("WME_CLICK",onHelpButtonMouseEvent);
            _SafeStr_6890.removeEventListener("WME_OVER",onHelpButtonMouseEvent);
            _SafeStr_6890.removeEventListener("WME_OUT",onHelpButtonMouseEvent);
            _SafeStr_6890 = null;
         }
         if(_SafeStr_7694)
         {
            _SafeStr_7694.removeEventListener("WME_OVER",onInputHoverRegionMouseEvent);
            _SafeStr_7694.removeEventListener("WME_OUT",onInputHoverRegionMouseEvent);
            _SafeStr_7694 = null;
         }
         if(_SafeStr_6618 != null)
         {
            _SafeStr_6618.dispose();
            _SafeStr_6618 = null;
         }
         if(_SafeStr_7093 != null)
         {
            _SafeStr_7093.reset();
            _SafeStr_7093.removeEventListener("timerComplete",onTypingTimerComplete);
            _SafeStr_7093 = null;
         }
         if(_SafeStr_7159 != null)
         {
            _SafeStr_7159.reset();
            _SafeStr_7159.removeEventListener("timerComplete",onIdleTimerComplete);
            _SafeStr_7159 = null;
         }
         if(_SafeStr_6796 != null)
         {
            _SafeStr_6796.reset();
            _SafeStr_6796.removeEventListener("timerComplete",onNuxIdleTimerComplete);
            _SafeStr_6796 = null;
         }
         if(_SafeStr_6916 != null)
         {
            _SafeStr_6916.reset();
            _SafeStr_6916.removeEventListener("timerComplete",onChatReminderTimer);
            _SafeStr_6916 = null;
         }
         if(_SafeStr_7069)
         {
            _SafeStr_7069.reset();
            _SafeStr_7069.removeEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_7069 = null;
         }
         if(_window && _window.desktop)
         {
            _window.desktop.removeChild(_window);
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6618 != null)
         {
            return;
         }
         var _loc1_:XmlAsset = _SafeStr_6541.assets.getAssetByName("chatinput_window_new") as XmlAsset;
         if(_loc1_ == null || _loc1_.content == null)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
         _window.width = _window.desktop.width;
         _window.height = _window.desktop.height;
         _window.invalidate();
         _SafeStr_9630 = _SafeCls_5986(_window.findChildByName("chatstyles_menu"));
         _SafeStr_6618 = _window.findChildByName("bubblecont") as _SafeCls_5986;
         _SafeStr_6618.tags.push("room_widget_chatinput");
         _SafeStr_6555 = _SafeStr_6618.findChildByName("chat_input") as ITextFieldWindow;
         _SafeStr_9302 = _SafeStr_6618.findChildByName("input_border");
         _SafeStr_8316 = _SafeStr_6618.findChildByName("block_text");
         _SafeStr_7694 = IRegionWindow(_SafeStr_6618.findChildByName("helpbutton_show_hover_region"));
         _SafeStr_7694.addEventListener("WME_OVER",onInputHoverRegionMouseEvent);
         _SafeStr_7694.addEventListener("WME_OUT",onInputHoverRegionMouseEvent);
         updatePosition();
         _SafeStr_6555.setParamFlag(1,true);
         _SafeStr_6555.addEventListener("WME_DOWN",windowMouseEventProcessor);
         _SafeStr_6555.addEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
         _SafeStr_6555.addEventListener("WKE_KEY_UP",keyUpHandler);
         _SafeStr_6555.addEventListener("WE_CHANGE",onInputChanged);
         _SafeStr_6555.addEventListener("WME_OVER",onInputHoverRegionMouseEvent);
         _SafeStr_6555.addEventListener("WME_OUT",onInputHoverRegionMouseEvent);
         _SafeStr_6555.toolTipDelay = 0;
         _SafeStr_6555.toolTipIsDynamic = true;
         _SafeStr_8397 = true;
         _SafeStr_6555.setTextFormat(_SafeStr_9487);
         _SafeStr_6921 = "";
         _window.addEventListener("WE_PARENT_RESIZED",updatePosition);
         _window.addEventListener("WE_PARENT_ADDED",updatePosition);
         createOrUpdateChatStylesView();
         createAndAttachDimmerWindow();
         _SafeStr_6890 = _SafeCls_6168(_window.findChildByName("helpbutton"));
         _SafeStr_6890.addEventListener("WME_CLICK",onHelpButtonMouseEvent);
         _SafeStr_6890.addEventListener("WME_OVER",onHelpButtonMouseEvent);
         _SafeStr_6890.addEventListener("WME_OUT",onHelpButtonMouseEvent);
         _SafeStr_6890.visible = false;
      }
      
      public function createOrUpdateChatStylesView() : void
      {
         var _loc5_:ISessionDataManager = null;
         var _loc6_:_SafeCls_4303 = null;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Boolean = false;
         var _loc7_:_SafeCls_6107 = null;
         if(customChatStylesEnabled() && !_SafeStr_6541.handler.container.roomSession.isGameSession && _SafeStr_6541.handler.container.freeFlowChat != null && _SafeStr_6541.handler.container.freeFlowChat.chatStyleLibrary != null)
         {
            _loc5_ = _SafeStr_6541.handler.container.sessionDataManager;
            _loc6_ = _SafeStr_6541.handler.container.freeFlowChat;
            _loc1_ = [];
            _loc2_ = _SafeStr_6541.roomUi.getProperty("disabled.custom.chat.styles").split(",");
            _loc3_ = _loc5_.hasSecurity(4);
            for each(var _loc4_ in _loc6_.chatStyleLibrary.getStyleIds())
            {
               _loc7_ = _loc6_.chatStyleLibrary.getStyle(_loc4_);
               if(!_loc7_.isSystemStyle)
               {
                  if(isNftChatStyle(_loc4_))
                  {
                     if(_loc5_.hasNftChatStyle(_loc4_))
                     {
                        _loc1_.push(_loc4_);
                     }
                  }
                  else
                  {
                     if(isStaticStyle(_loc4_) && !_loc7_.purchasable)
                     {
                        if(_loc7_.isStaffOverrideable && _loc3_)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(_loc7_.isAmbassadorOnly && (_loc3_ || _loc5_.isAmbassador))
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(_loc2_.indexOf(_loc4_.toString()) != -1)
                        {
                           continue;
                        }
                        if(_loc7_.isHcOnly && _loc5_.hasClub)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(!_loc7_.isHcOnly && !_loc7_.isAmbassadorOnly)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                     }
                     if(_loc5_.hasPurchasableChatStyle(_loc4_))
                     {
                        _loc1_.push(_loc4_);
                     }
                  }
               }
            }
            createChatStyleSelectorMenuItems(_loc1_);
         }
         else if(_SafeStr_6618.findChildByName("chat_input_container") is IItemListWindow)
         {
            IItemListWindow(_SafeStr_6618.findChildByName("chat_input_container")).removeListItemAt(0);
         }
      }
      
      private function isNftChatStyle(param1:int) : Boolean
      {
         return param1 >= 1000 && param1 <= 9999;
      }
      
      private function isPurchasableStyle(param1:int) : Boolean
      {
         return param1 >= 10000 && param1 <= 99999;
      }
      
      private function isStaticStyle(param1:int) : Boolean
      {
         return param1 < 1000;
      }
      
      private function customChatStylesEnabled() : Boolean
      {
         return _SafeStr_6541.roomUi.getBoolean("custom.chat.styles.enabled");
      }
      
      private function createAndAttachDimmerWindow() : void
      {
         var _loc1_:_SafeCls_5959 = null;
         if(RoomEnterEffect.isRunning())
         {
            _loc1_ = _SafeStr_6541.windowManager.createWindow("chat_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,_SafeStr_6618.width,_SafeStr_6618.height),null,0);
            _loc1_.color = 0;
            _loc1_.blend = 0.3;
            _SafeStr_6618.addChild(_loc1_);
            _SafeStr_6618.invalidate();
            if(_SafeStr_7069 == null)
            {
               _SafeStr_7069 = new Timer(RoomEnterEffect.totalRunningTime,1);
               _SafeStr_7069.addEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_7069.start();
            }
         }
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         _SafeStr_7069.removeEventListener("timerComplete",onRemoveDimmer);
         _SafeStr_7069 = null;
         var _loc2_:_SafeCls_5959 = _SafeStr_6618.findChildByName("chat_dimmer");
         if(_loc2_ != null)
         {
            _SafeStr_6618.removeChild(_loc2_);
            _SafeStr_6541.windowManager.destroy(_loc2_);
         }
      }
      
      public function updatePosition(param1:_SafeCls_5966 = null, param2:int = 10000, param3:int = 10000) : void
      {
         _window.width = _window.desktop.width;
         _window.height = _window.desktop.height;
         var _loc9_:Point = new Point();
         if(!_SafeStr_6618)
         {
            return;
         }
         var _loc4_:int = widget.getToolBarWidth();
         var _loc6_:int = widget.getFriendBarWidth();
         var _loc5_:int = _window.desktop.width / 2 - _SafeStr_6618.width / 2;
         var _loc7_:int = 0;
         var _loc8_:int = _SafeStr_6618.width + 12;
         if(_window.desktop.width - _loc4_ - _loc6_ > _loc8_)
         {
            _loc7_ = _loc4_ + 12;
            _SafeStr_6618.y = _window.desktop.height - 104;
            if(_loc5_ + _SafeStr_6618.width > _window.desktop.width - _loc6_)
            {
               _loc5_ = 0;
            }
         }
         else
         {
            _loc7_ = widget.getRoomToolsWidth() + 12;
            _SafeStr_6618.y = _window.desktop.height - 160;
         }
         _SafeStr_6618.x = Math.max(_loc5_,_loc7_);
         if(_SafeStr_7327)
         {
            _SafeStr_7327.alignMenuToSelector();
         }
      }
      
      private function onSend(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8397)
         {
            sendChatFromInputField();
         }
      }
      
      public function hideFloodBlocking() : void
      {
         _SafeStr_6555.visible = true;
         _SafeStr_8316.visible = false;
      }
      
      public function showFloodBlocking() : void
      {
         _SafeStr_6555.visible = false;
         _SafeStr_8316.visible = true;
      }
      
      public function updateBlockText(param1:int) : void
      {
         _SafeStr_8316.caption = _SafeStr_6541.localizations.registerParameter("chat.input.alert.flood","time",param1.toString());
      }
      
      public function displaySpecialChatMessage(param1:String, param2:String = "") : void
      {
         if(_SafeStr_6618 == null || _SafeStr_6555 == null)
         {
            return;
         }
         _SafeStr_6555.enable();
         _SafeStr_6555.selectable = true;
         _SafeStr_6555.text = "";
         setInputFieldFocus();
         _SafeStr_6555.text += param1 + " ";
         if(param2.length > 0)
         {
            _SafeStr_6555.text += param2 + " ";
         }
         _SafeStr_6555.setSelection(_SafeStr_6555.text.length,_SafeStr_6555.text.length);
         _SafeStr_6921 = _SafeStr_6555.text;
      }
      
      private function windowMouseEventProcessor(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         setInputFieldFocus();
      }
      
      private function windowKeyEventProcessor(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         var _loc7_:* = 0;
         var _loc3_:Boolean = false;
         var _loc6_:WindowKeyboardEvent = null;
         var _loc4_:KeyboardEvent = null;
         var _loc8_:String = null;
         var _loc5_:Array = null;
         if(_SafeStr_6618 == null || _SafeStr_6541 == null || _SafeStr_6541.floodBlocked)
         {
            return;
         }
         if(anotherFieldHasFocus())
         {
            return;
         }
         setInputFieldFocus();
         if(param1 is WindowKeyboardEvent)
         {
            _loc6_ = param1 as WindowKeyboardEvent;
            _loc7_ = _loc6_.charCode;
            _loc3_ = _loc6_.shiftKey;
         }
         if(param1 is KeyboardEvent)
         {
            _loc4_ = param1 as KeyboardEvent;
            _loc7_ = _loc4_.charCode;
            _loc3_ = _loc4_.shiftKey;
         }
         if(_loc4_ == null && _loc6_ == null)
         {
            return;
         }
         if(_loc7_ == 32)
         {
            checkSpecialKeywordForInput();
         }
         if(_loc7_ == 13)
         {
            sendChatFromInputField(_loc3_);
            setButtonPressedState(true);
         }
         if(_loc7_ == 8)
         {
            if(_SafeStr_6555 != null)
            {
               _loc8_ = _SafeStr_6555.text;
               _loc5_ = _loc8_.split(" ");
               if(_loc5_[0] == _SafeStr_8647 && _loc5_.length == 3 && _loc5_[2] == "")
               {
                  _SafeStr_6555.text = "";
                  _SafeStr_6921 = "";
               }
            }
         }
      }
      
      private function keyUpHandler(param1:WindowKeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            setButtonPressedState(false);
         }
      }
      
      private function setButtonPressedState(param1:Boolean) : void
      {
      }
      
      private function onInputChanged(param1:_SafeCls_5966) : void
      {
         var _loc2_:ITextFieldWindow = param1.window as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7159.reset();
         var _loc3_:* = _loc2_.text.length == 0;
         if(_loc3_)
         {
            _SafeStr_2764 = false;
            _SafeStr_7093.start();
         }
         else
         {
            if(_loc2_.text.length > _SafeStr_6921.length + 1)
            {
               if(_SafeStr_6541.allowPaste)
               {
                  _SafeStr_6541.setLastPasteTime();
               }
               else
               {
                  _loc2_.text = "";
               }
            }
            _SafeStr_6921 = _loc2_.text;
            if(!_SafeStr_2764)
            {
               _SafeStr_2764 = true;
               _SafeStr_7093.reset();
               _SafeStr_7093.start();
            }
            _SafeStr_7159.start();
            if(_SafeStr_6796 != null)
            {
               _SafeStr_6796.reset();
               _SafeStr_6796 = null;
            }
         }
      }
      
      private function checkSpecialKeywordForInput() : void
      {
         if(_SafeStr_6555 == null || _SafeStr_6555.text == "")
         {
            return;
         }
         var _loc2_:String = _SafeStr_6555.text;
         var _loc1_:String = _SafeStr_6541.selectedUserName;
         if(_loc2_ == _SafeStr_8647)
         {
            if(_loc1_.length > 0)
            {
               _SafeStr_6555.text += " " + _SafeStr_6541.selectedUserName;
               _SafeStr_6555.setSelection(_SafeStr_6555.text.length,_SafeStr_6555.text.length);
               _SafeStr_6921 = _SafeStr_6555.text;
            }
         }
      }
      
      private function onIdleTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_2764)
         {
            _SafeStr_8149 = false;
         }
         _SafeStr_2764 = false;
         sendTypingMessage();
      }
      
      private function onNuxIdleTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_6796 != null)
         {
            _SafeStr_6796.reset();
            _SafeStr_6796.removeEventListener("timerComplete",onNuxIdleTimerComplete);
            _SafeStr_6796 = null;
         }
         highlightChatInput();
      }
      
      private function onTypingTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_2764)
         {
            _SafeStr_8149 = true;
         }
         sendTypingMessage();
      }
      
      private function sendTypingMessage() : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         if(_SafeStr_6541.floodBlocked)
         {
            return;
         }
         var _loc1_:RoomWidgetChatTypingMessage = new RoomWidgetChatTypingMessage(_SafeStr_2764);
         _SafeStr_6541.messageListener.processWidgetMessage(_loc1_);
      }
      
      private function highlightChatInput() : void
      {
         _SafeStr_6555.text = widget.localizations.getLocalization("widgets.chatinput.mode.remind.noobie");
         _SafeStr_6916 = new Timer(500);
         _SafeStr_6916.addEventListener("timer",onChatReminderTimer);
         _SafeStr_6916.start();
         widget.windowManager.registerHintWindow("nux_chat_reminder",_SafeStr_6555);
         widget.windowManager.showHint("nux_chat_reminder");
      }
      
      private function onChatReminderTimer(param1:TimerEvent) : void
      {
         _SafeStr_9097 = _SafeStr_9097 + 1;
         if(_SafeStr_9097 % 2 != 0)
         {
            _SafeStr_6541.mainWindow.y -= 1;
         }
         else
         {
            _SafeStr_6541.mainWindow.y += 1;
         }
         if(_SafeStr_9097 >= 10)
         {
            _SafeStr_6916.reset();
            _SafeStr_6916 = null;
            _SafeStr_6541.mainWindow.y = 0;
            chatBarReminderShown();
         }
      }
      
      private function chatBarReminderShown() : void
      {
         widget.handler.container.config.setProperty("nux.chat.reminder.shown","1");
         if(_SafeStr_6916 != null)
         {
            _SafeStr_6916.reset();
         }
         widget.windowManager.hideHint();
         widget.windowManager.unregisterHintWindow("nux_chat_reminder");
      }
      
      private function setInputFieldFocus() : void
      {
         if(_SafeStr_6555 == null)
         {
            return;
         }
         if(_SafeStr_6916 != null)
         {
            chatBarReminderShown();
         }
         if(_SafeStr_8397)
         {
            _SafeStr_6555.text = "";
            _SafeStr_6555.textColor = 0;
            _SafeStr_6555.italic = false;
            _SafeStr_8397 = false;
            _SafeStr_6921 = "";
         }
         _SafeStr_6555.focus();
      }
      
      public function setInputFieldColor(param1:uint) : void
      {
         if(_SafeStr_6555 == null)
         {
            return;
         }
         _SafeStr_6555.textColor = param1;
         _SafeStr_6555.defaultTextFormat.color = param1;
      }
      
      private function sendChatFromInputField(param1:Boolean = false) : void
      {
         if(_SafeStr_6555 == null || _SafeStr_6555.text == "")
         {
            return;
         }
         var _loc7_:int = param1 ? 2 : 0;
         var _loc6_:String = _SafeStr_6555.text;
         var _loc4_:Array = _loc6_.split(" ");
         var _loc2_:String = "";
         var _loc5_:String = "";
         switch(_loc4_[0])
         {
            case _SafeStr_8647:
               _loc7_ = 1;
               _loc2_ = _loc4_[1];
               _loc5_ = _SafeStr_8647 + " " + _loc2_ + " ";
               _loc4_.shift();
               _loc4_.shift();
               break;
            case _chatModeIdShout:
               _loc7_ = 2;
               _loc4_.shift();
               break;
            case _SafeStr_10051:
               _loc7_ = 0;
               _loc4_.shift();
         }
         _loc6_ = _loc4_.join(" ");
         var _loc3_:int = 0;
         if(customChatStylesEnabled() && _SafeStr_7327 != null)
         {
            _loc3_ = _SafeStr_7327.selectedStyleId;
         }
         if(_SafeStr_6541 != null)
         {
            if(_SafeStr_7093.running)
            {
               _SafeStr_7093.reset();
            }
            if(_SafeStr_7159.running)
            {
               _SafeStr_7159.reset();
            }
            _SafeStr_6541.sendChat(_loc6_,_loc7_,_loc2_,_loc3_);
            _SafeStr_2764 = false;
            if(_SafeStr_8149)
            {
               sendTypingMessage();
            }
            _SafeStr_8149 = false;
         }
         if(_SafeStr_6555 != null)
         {
            _SafeStr_6555.text = _loc5_;
         }
         _SafeStr_6921 = _loc5_;
      }
      
      private function anotherFieldHasFocus() : Boolean
      {
         var _loc3_:Stage = null;
         var _loc2_:InteractiveObject = null;
         if(_SafeStr_6555 != null)
         {
            if(_SafeStr_6555.focused)
            {
               return false;
            }
         }
         var _loc1_:DisplayObject = _SafeStr_6618.context.getDesktopWindow().getDisplayObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.stage;
            if(_loc3_ != null)
            {
               _loc2_ = _loc3_.focus;
               if(_loc2_ == null)
               {
                  return false;
               }
               if(_loc2_ is TextField)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _SafeStr_6541.handler.container.sessionDataManager;
      }
      
      private function createChatStyleSelectorMenuItems(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!_SafeStr_7327)
         {
            _SafeStr_7327 = new ChatStyleSelector(this,_SafeCls_5986(_SafeStr_6618.findChildByName("styles")),sessionDataManager);
            _SafeStr_7327.gridColumns = param1.length / 6 + 1;
         }
         else
         {
            _SafeStr_7327.clear();
         }
         _loc3_ = param1.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = int(param1[_loc3_]);
            _SafeStr_7327.addItem(_loc2_,_SafeStr_6541.handler.container.freeFlowChat.chatStyleLibrary.getStyle(_loc2_).selectorPreview);
            _loc3_--;
         }
         _SafeStr_7327.initSelection();
      }
      
      public function get widget() : RoomChatInputWidget
      {
         return _SafeStr_6541;
      }
      
      public function get chatStyleMenuContainer() : _SafeCls_5986
      {
         return _SafeStr_9630;
      }
      
      public function getChatInputY() : int
      {
         if(!_window || !_window.findChildByName("chat_input_container"))
         {
            return 0;
         }
         var _loc1_:Point = new Point();
         _window.findChildByName("chat_input_container").getGlobalPosition(_loc1_);
         return _loc1_.y;
      }
      
      public function getChatWindowElements() : Array
      {
         return [_SafeStr_6618,_SafeStr_6555];
      }
      
      private function onHelpButtonMouseEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6541.roomUi.context.createLinkEvent("habbopages/chat/commands");
         }
         if(param1.type == "WME_OVER")
         {
            _SafeStr_6890.visible = true;
            _SafeStr_8450 = true;
            stopHelpButtonHideTimer();
         }
         else if(param1.type == "WME_OUT")
         {
            _SafeStr_8450 = false;
            startHelpButtonHideTimer();
         }
      }
      
      private function onInputHoverRegionMouseEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_OVER")
         {
            _SafeStr_6890.visible = true;
            stopHelpButtonHideTimer();
         }
         else if(param1.type == "WME_OUT" && !_SafeStr_8450)
         {
            startHelpButtonHideTimer();
         }
      }
      
      private function startHelpButtonHideTimer() : void
      {
         if(_SafeStr_7509 != null)
         {
            stopHelpButtonHideTimer();
         }
         _SafeStr_7509 = new Timer(400);
         _SafeStr_7509.addEventListener("timer",onHelpButtonHideTimer);
         _SafeStr_7509.start();
      }
      
      private function onHelpButtonHideTimer(param1:TimerEvent) : void
      {
         if(!_SafeStr_8450 && _SafeStr_6890)
         {
            _SafeStr_6890.visible = false;
         }
         stopHelpButtonHideTimer();
      }
      
      private function stopHelpButtonHideTimer() : void
      {
         if(!_SafeStr_7509)
         {
            return;
         }
         _SafeStr_7509.stop();
         _SafeStr_7509.removeEventListener("timer",onHelpButtonHideTimer);
         _SafeStr_7509 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6107 = "_-E1H"
 * @identifier _SafeCls_6168 = "_-O1u"
 * @identifier _SafeStr_2764 = "_-e1B"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6555 = "_-n15"
 * @identifier _SafeStr_6618 = "_-62r"
 * @identifier _SafeStr_6796 = "_-Ll"
 * @identifier _SafeStr_6890 = "_-o1"
 * @identifier _SafeStr_6916 = "_-Q9"
 * @identifier _SafeStr_6921 = "_-42w"
 * @identifier _SafeStr_7069 = "_-lQ"
 * @identifier _SafeStr_7093 = "_-K1h"
 * @identifier _SafeStr_7159 = "_-5q"
 * @identifier _SafeStr_7327 = "_-br"
 * @identifier _SafeStr_7509 = "_-v17"
 * @identifier _SafeStr_7694 = "_-t1K"
 * @identifier _SafeStr_8149 = "_-u13"
 * @identifier _SafeStr_8316 = "_-02X"
 * @identifier _SafeStr_8397 = "_-Y15"
 * @identifier _SafeStr_8450 = "_-F2D"
 * @identifier _SafeStr_8647 = "_-Gf"
 * @identifier _SafeStr_9097 = "_-Mr"
 * @identifier _SafeStr_9180 = "_-F2G"
 * @identifier _SafeStr_9302 = "_-819"
 * @identifier _SafeStr_9487 = "_-G1i"
 * @identifier _SafeStr_9630 = "_-DD"
 * @identifier _SafeStr_10051 = "_-010"
 */
