package com.sulake.habbo.freeflowchat
{
   import _SafePkg_314._SafeCls_313;
   import _SafePkg_368._SafeCls_1023;
   import _SafePkg_207._SafeCls_297;
   import _SafePkg_207._SafeCls_206;
   import _SafePkg_447._SafeCls_2056;
   import _SafePkg_263._SafeCls_949;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_174._SafeCls_1096;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.freeflowchat.data.ChatEventHandler;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.data.RoomSessionEventHandler;
   import com.sulake.habbo.freeflowchat.history.ChatHistoryBuffer;
   import com.sulake.habbo.freeflowchat.history.visualization.ChatHistoryScrollView;
   import com.sulake.habbo.freeflowchat.history.visualization.ChatHistoryTray;
   import com.sulake.habbo.freeflowchat.style._SafeCls_6135;
   import com.sulake.habbo.freeflowchat.viewer.ChatBubbleFactory;
   import com.sulake.habbo.freeflowchat.viewer.ChatFlowViewer;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatMarkup;
   import com.sulake.habbo.freeflowchat.viewer.simulation.ChatFlowStage;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style.ChatStyle;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.moderation.IHabboModeration;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboGameManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboModeration;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class HabboFreeFlowChat extends _SafeCls_54 implements _SafeCls_4303
   {
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _roomEngine:IRoomEngine;
      
      private var _navigator:_SafeCls_4296;
      
      private var _moderation:IHabboModeration;
      
      private var _roomUI:IRoomUI;
      
      private var _gameManager:_SafeCls_4299;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _toolbar:IHabboToolbar;
      
      private var _communication:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _SafeStr_8253:ChatEventHandler;
      
      private var _SafeStr_8107:RoomSessionEventHandler;
      
      private var _SafeStr_7284:ChatHistoryBuffer;
      
      private var _SafeStr_6948:ChatFlowStage;
      
      private var _SafeStr_8469:ChatHistoryScrollView;
      
      private var _chatHistoryPulldown:ChatHistoryTray;
      
      private var _SafeStr_7064:ChatFlowViewer;
      
      private var _SafeStr_7990:ChatViewController;
      
      private var _SafeStr_7368:ChatBubbleFactory;
      
      private var _SafeStr_7912:Boolean = false;
      
      private var _isInRoom:Boolean = false;
      
      private var _SafeStr_8249:_SafeCls_2056;
      
      private var _SafeStr_9198:Boolean = false;
      
      private var _SafeStr_2522:int = 1;
      
      private var _SafeStr_8913:Boolean = false;
      
      private var _SafeStr_10075:Boolean = false;
      
      public function HabboFreeFlowChat(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      public static function getTimeStampNow() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:Number = Number(_loc1_.getHours());
         var _loc4_:Number = Number(_loc1_.getMinutes());
         var _loc3_:Number = Number(_loc1_.getSeconds());
         var _loc5_:String = _loc2_ < 10 ? "0" + _loc2_ : _loc2_.toString();
         _loc5_ = _loc5_ + ":" + (_loc4_ < 10 ? "0" + _loc4_ : _loc4_.toString());
         return _loc5_ + ":" + (_loc3_ < 10 ? "0" + _loc3_ : _loc3_.toString());
      }
      
      public static function create9SliceSprite(param1:Rectangle, param2:BitmapData) : Sprite
      {
         var _loc8_:int = 0;
         var _loc5_:Number = NaN;
         var _loc9_:int = 0;
         var _loc7_:Sprite = new Sprite();
         var _loc3_:Array = [param1.left,param1.right,param2.width];
         var _loc4_:Array = [param1.top,param1.bottom,param2.height];
         _loc7_.graphics.clear();
         _loc8_ = 0;
         while(_loc8_ < 3)
         {
            _loc5_ = 0;
            _loc9_ = 0;
            while(_loc9_ < 3)
            {
               _loc7_.graphics.beginBitmapFill(param2);
               _loc7_.graphics.drawRect(0,_loc5_,_loc3_[_loc8_] - 0,_loc4_[_loc9_] - _loc5_);
               _loc7_.graphics.endFill();
               _loc5_ = Number(_loc4_[_loc9_]);
               _loc9_++;
            }
            var _loc6_:Number = Number(_loc3_[_loc8_]);
            _loc8_++;
         }
         _loc7_.scale9Grid = param1;
         return _loc7_;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         },false),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboModeration(),function(param1:IHabboModeration):void
         {
            _moderation = param1;
         },false),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDHabboGameManager(),function(param1:_SafeCls_4299):void
         {
            _gameManager = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         },false),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1096(onGuestRoomData));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1023(onPerkAllowances));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_313(onAccountPreferences));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_949(onRoomChatSettings));
      }
      
      private function onPerkAllowances(param1:_SafeCls_1023) : void
      {
         var _loc2_:Boolean = _SafeStr_7912;
         _SafeStr_7912 = true;
         if(!_loc2_ && _SafeStr_7912)
         {
            _SafeStr_7368 = new ChatBubbleFactory(this);
            if(!isDisabledInPreferences)
            {
               _SafeStr_8253 = new ChatEventHandler(this);
               _SafeStr_8107 = new RoomSessionEventHandler(this);
               _SafeStr_7284 = new ChatHistoryBuffer(this);
            }
            if(_isInRoom)
            {
               roomEntered();
            }
         }
         else if(_loc2_ && !_SafeStr_7912)
         {
            if(_SafeStr_7368)
            {
               _SafeStr_7368.dispose();
               _SafeStr_7368 = null;
            }
            if(_SafeStr_8253)
            {
               _SafeStr_8253.dispose();
               _SafeStr_8253 = null;
            }
            if(_SafeStr_8107)
            {
               _SafeStr_8107.dispose();
               _SafeStr_8107 = null;
            }
            if(_SafeStr_7284)
            {
               _SafeStr_7284.dispose();
               _SafeStr_7284 = null;
            }
            roomLeft();
         }
      }
      
      private function onGuestRoomData(param1:_SafeCls_1096) : void
      {
         if(_SafeStr_7284 && !_SafeStr_8913)
         {
            _SafeStr_7284.insertRoomChange(param1.getParser().data);
         }
         _SafeStr_8913 = true;
         _SafeStr_8249 = param1.getParser().chatSettings;
         if(_SafeStr_6948)
         {
            _SafeStr_6948.refreshSettings();
         }
      }
      
      private function onRoomEnter(param1:_SafeCls_674) : void
      {
         _SafeStr_8913 = false;
         clear();
      }
      
      private function onRoomChatSettings(param1:_SafeCls_949) : void
      {
         _SafeStr_8249 = param1.getParser().chatSettings;
         if(_isInRoom && _SafeStr_6948)
         {
            _SafeStr_6948.refreshSettings();
         }
      }
      
      private function onAccountPreferences(param1:_SafeCls_313) : void
      {
         setIsDisabledInPreferences(param1.getParser().freeFlowChatDisabled,true);
         _SafeStr_2522 = param1.getParser().preferedChatStyle;
      }
      
      public function getRoomChangeBitmap() : BitmapData
      {
         return BitmapData(assets.getAssetByName("room_change").content);
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get gameManager() : _SafeCls_4299
      {
         return _gameManager;
      }
      
      public function get localizations() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function roomEntered() : void
      {
         _isInRoom = true;
         if(_SafeStr_7912 && _SafeStr_7368 && _SafeStr_8253 && _SafeStr_8107)
         {
            _SafeStr_6948 = new ChatFlowStage(this);
            _SafeStr_7064 = new ChatFlowViewer(this,_SafeStr_6948);
            _SafeStr_8469 = new ChatHistoryScrollView(this,_SafeStr_7284);
            _chatHistoryPulldown = new ChatHistoryTray(this,_SafeStr_8469);
            _SafeStr_7990 = new ChatViewController(this,_SafeStr_7064,_chatHistoryPulldown);
         }
      }
      
      public function roomLeft() : void
      {
         if(_chatHistoryPulldown)
         {
            _chatHistoryPulldown.dispose();
            _chatHistoryPulldown = null;
         }
         if(_SafeStr_8469)
         {
            _SafeStr_8469.dispose();
            _chatHistoryPulldown = null;
         }
         if(_SafeStr_7064)
         {
            _SafeStr_7064.dispose();
            _SafeStr_7064 = null;
         }
         if(_SafeStr_6948)
         {
            _SafeStr_6948.dispose();
            _SafeStr_6948 = null;
         }
         if(_SafeStr_7990)
         {
            _SafeStr_7990.dispose();
            _SafeStr_7990 = null;
         }
         _isInRoom = false;
      }
      
      private function fixHtml(param1:ChatItem, param2:ChatStyle) : void
      {
         if(!param2.allowHTML)
         {
            param1.text = param1.text.replace(/</g,"&lt;").replace(/>/g,"&gt;");
            param1.text = param1.text.replace(/&#[0-9]+;/g,"");
            param1.text = param1.text.replace(/&#x[0-9]+;/g,"");
         }
         if(param2.isNotification)
         {
            param1.text = ChatMarkup.applyToElements(param1.text);
         }
         param1.text = ChatMarkup.applyColourToChat(param1.text);
      }
      
      public function insertChat(param1:ChatItem) : void
      {
         var _loc2_:PooledChatBubble = null;
         var _loc4_:Point = null;
         if(!_SafeStr_7912 || !_SafeStr_7284 || !_SafeStr_6948 || isDisabledInPreferences)
         {
            return;
         }
         var _loc3_:ChatStyle = ChatStyle(chatStyleLibrary.getStyle(param1.style));
         fixHtml(param1,_loc3_);
         _SafeStr_7284.insertChat(param1);
         try
         {
            _loc2_ = _SafeStr_7368.getNewChatBubble(param1);
         }
         catch(e:Error)
         {
            if(e.errorID == 2015)
            {
               return;
            }
            throw e;
         }
         _loc4_ = _SafeStr_6948.insertBubble(_loc2_);
         _SafeStr_7064.insertBubble(_loc2_,_loc4_);
      }
      
      public function getScreenPointFromRoomLocation(param1:int, param2:IVector3d) : Point
      {
         var _loc9_:Point = null;
         var _loc5_:Point = null;
         if(_roomEngine == null || _SafeStr_7064 == null || _SafeStr_7064.rootDisplayObject.stage == null)
         {
            return ZERO_POINT;
         }
         var _loc3_:int = HabboComponentFlags.isRoomViewerMode(flags) ? 1 : -1;
         var _loc8_:IRoomGeometry = roomEngine.getRoomCanvasGeometry(param1,_loc3_);
         var _loc7_:Number = roomEngine.getRoomCanvasScale(param1);
         var _loc6_:Number = _SafeStr_7064.rootDisplayObject.stage.stageWidth * _loc7_ / 2;
         var _loc4_:Number = _SafeStr_7064.rootDisplayObject.stage.stageHeight * _loc7_ / 2;
         if(_loc8_ != null && param2 != null)
         {
            _loc9_ = _loc8_.getScreenPoint(param2);
            if(_loc9_ != null)
            {
               _loc6_ += _loc9_.x * _loc7_;
               _loc4_ += _loc9_.y * _loc7_;
               _loc5_ = roomEngine.getRoomCanvasScreenOffset(param1);
               if(_loc5_ != null)
               {
                  _loc6_ += _loc5_.x;
                  _loc4_ += _loc5_.y;
               }
            }
         }
         return new Point(_loc6_,_loc4_);
      }
      
      public function get chatFlowViewer() : ChatFlowViewer
      {
         return _SafeStr_7064;
      }
      
      public function get chatBubbleFactory() : ChatBubbleFactory
      {
         return _SafeStr_7368;
      }
      
      public function get chatHistoryScrollView() : ChatHistoryScrollView
      {
         return _SafeStr_8469;
      }
      
      public function get displayObject() : DisplayObject
      {
         if(_SafeStr_7990)
         {
            return _SafeStr_7990.rootDisplayObject;
         }
         return null;
      }
      
      public function disableRoomMouseEventsLeftOfX(param1:int) : void
      {
         _roomEngine.mouseEventsDisabledLeftToX = param1;
      }
      
      public function selectAvatarWithChatItem(param1:ChatItem) : void
      {
         selectAvatar(param1.roomId,param1.userId);
      }
      
      public function selectAvatar(param1:int, param2:int) : void
      {
         if(_roomUI == null)
         {
            return;
         }
         var _loc3_:IRoomDesktop = _roomUI.desktop;
         _loc3_.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",param2,100));
         roomEngine.selectAvatar(param1,param2);
         var _loc6_:IRoomSession = _roomSessionManager.getSession(param1);
         if(_loc6_)
         {
            var _loc5_:_SafeCls_6113 = _loc6_.userDataManager.getUserDataByIndex(param2);
            if(_loc5_ != null)
            {
               var _loc4_:_SafeCls_6113 = _roomSessionManager.getSession(param1).userDataManager.getUserDataByIndex(param2);
               if(_loc4_ && _moderation)
               {
                  _moderation.userSelected(null.webID,null.name);
               }
            }
         }
      }
      
      public function get roomChatSettings() : _SafeCls_2056
      {
         return _SafeStr_8249;
      }
      
      public function get roomChatBorderLimited() : Boolean
      {
         if(_SafeStr_8249)
         {
            return _SafeStr_8249.mode == 1;
         }
         return false;
      }
      
      public function clickHasToPropagate(param1:MouseEvent) : Boolean
      {
         return _roomUI ? _roomUI.mouseEventPositionHasContextMenu(param1) : false;
      }
      
      public function get chatStyleLibrary() : _SafeCls_6135
      {
         return _SafeStr_7368 ? _SafeStr_7368.chatStyleLibrary : null;
      }
      
      public function get isDisabledInPreferences() : Boolean
      {
         return _SafeStr_9198 && !getBoolean("chat.disable_old_chat");
      }
      
      public function set isDisabledInPreferences(param1:Boolean) : void
      {
         setIsDisabledInPreferences(param1,false);
      }
      
      public function setIsDisabledInPreferences(param1:Boolean, param2:Boolean) : void
      {
         if(getBoolean("chat.disable_old_chat"))
         {
            return;
         }
         if(param1 && !_SafeStr_10075)
         {
            _SafeStr_10075 = true;
            _windowManager.confirm("${chat.old_chat_discontinuation.title}","${chat.old_chat_discontinuation.message}",0,onDiscontinuationConfirmed);
         }
         _SafeStr_9198 = param1;
         if(!param2)
         {
            _communication.connection.send(new _SafeCls_297(_SafeStr_9198));
         }
      }
      
      private function onDiscontinuationConfirmed(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            isDisabledInPreferences = false;
         }
      }
      
      public function get preferedChatStyle() : int
      {
         return _SafeStr_2522;
      }
      
      public function set preferedChatStyle(param1:int) : void
      {
         _SafeStr_2522 = param1;
         _communication.connection.send(new _SafeCls_206(_SafeStr_2522));
      }
      
      public function clear() : void
      {
         if(_SafeStr_6948)
         {
            _SafeStr_6948.clear();
         }
      }
      
      public function toggleVisibility() : void
      {
         if(isDisabledInPreferences || !_SafeStr_7912 || !_chatHistoryPulldown)
         {
            return;
         }
         _chatHistoryPulldown.toggleHistoryVisibility();
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_chatHistoryPulldown != null)
         {
            _chatHistoryPulldown.visible = param1;
         }
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function createPreviewBitmap(param1:String, param2:int) : BitmapData
      {
         var _loc6_:ChatStyle = chatStyleLibrary.getStyle(param2) as ChatStyle;
         if(_loc6_ == null)
         {
            return null;
         }
         var _loc3_:RoomSessionChatEvent = new RoomSessionChatEvent("RSCE_CHAT_EVENT",null,-1,"",0);
         var _loc4_:ChatItem = new ChatItem(_loc3_,getTimer(),null,0,null,null,null,param1);
         var _loc5_:PooledChatBubble = new PooledChatBubble(this);
         _loc5_.chatItem = _loc4_;
         _loc5_.face = null;
         _loc5_.style = _loc6_;
         _loc5_.recreate(param1,0,false);
         var _loc7_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         _loc7_.draw(_loc5_);
         return _loc7_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_206 = "_-VK"
 * @identifier _SafeCls_297 = "_-M18"
 * @identifier _SafeCls_313 = "_-T1f"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_949 = "_-fS"
 * @identifier _SafeCls_1023 = "_-4h"
 * @identifier _SafeCls_1096 = "_-I1A"
 * @identifier _SafeCls_2056 = "_-b17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6135 = "_-RO"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_207 = "_-Gy"
 * @identifier _SafePkg_263 = "_-g1K"
 * @identifier _SafePkg_314 = "_-21r"
 * @identifier _SafePkg_368 = "_-6r"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafeStr_2522 = "_-c1R"
 * @identifier _SafeStr_6948 = "_-I2W"
 * @identifier _SafeStr_7064 = "_-xk"
 * @identifier _SafeStr_7284 = "_-bq"
 * @identifier _SafeStr_7368 = "_-D13"
 * @identifier _SafeStr_7912 = "_-k3"
 * @identifier _SafeStr_7990 = "_-J2z"
 * @identifier _SafeStr_8107 = "_-r1C"
 * @identifier _SafeStr_8249 = "_-n3"
 * @identifier _SafeStr_8253 = "_-91M"
 * @identifier _SafeStr_8469 = "_-b1a"
 * @identifier _SafeStr_8913 = "_-b1r"
 * @identifier _SafeStr_9198 = "_-33"
 * @identifier _SafeStr_10075 = "_-Eo"
 */
