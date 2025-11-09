package com.sulake.habbo.moderation
{
   import _SafePkg_512._SafeCls_1276;
   import _SafePkg_689._SafeCls_860;
   import _SafePkg_263._SafeCls_510;
   import _SafePkg_232._SafeCls_380;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_1496._SafeCls_1634;
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.util._SafeCls_57;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.inventory.badges.BadgesModel;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6264;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6210;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6286;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6249;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6185;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_6186;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.ByteArray;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6003 extends _SafeCls_54
   {
      
      private static var MODERATION_BADGE_ID:int = -500;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _inventory:_SafeCls_4308;
      
      private var _notifications:_SafeCls_4763;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _navigator:_SafeCls_4296;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _window:_SafeCls_5986;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7160:_SafeCls_58 = null;
      
      private var _active:_SafeCls_6185 = null;
      
      private var _secretCode1:String = "";
      
      private var _secretCode2:String = "";
      
      private var _SafeStr_8918:uint = 0;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_6003(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_380(onBroadcastMessageEvent));
         _messageEvents.push(new _SafeCls_860(onBadgeRequestFulfilledEvent));
         _messageEvents.push(new _SafeCls_510(onWhisperMessageEvent));
         for each(var _loc4_ in _messageEvents)
         {
            addMessageEvent(_loc4_);
         }
      }
      
      private static function charsAtWordIndexes(param1:String, param2:int) : String
      {
         var _loc3_:Array = param1.split(" ");
         for each(var _loc5_ in _loc3_)
         {
            if(_loc5_.length > param2)
            {
               var _loc4_:String = "" + _loc5_.charAt(param2);
            }
         }
         return "";
      }
      
      private function onBroadcastMessageEvent(param1:_SafeCls_380) : void
      {
         var _loc2_:String = param1.getParser().messageText;
         onMaybeOpenModTools(_loc2_);
      }
      
      private function onWhisperMessageEvent(param1:_SafeCls_510) : void
      {
         var _loc7_:String = null;
         var _loc4_:MD5 = null;
         var _loc5_:ByteArray = null;
         var _loc8_:ByteArray = null;
         var _loc3_:String = null;
         var _loc6_:_SafeCls_1994 = _navigator.enteredGuestRoomData;
         var _loc2_:_SafeCls_1634 = param1.getParser();
         if(_loc6_ != null && _loc2_.styleId == 34)
         {
            _loc7_ = _loc6_.ownerName + "-" + _loc6_.roomName;
            _loc4_ = new MD5();
            _loc5_ = new ByteArray();
            _loc5_.writeUTFBytes(_loc7_);
            _loc8_ = _loc4_.hash(_loc5_);
            _loc3_ = _SafeCls_57.fromArray(_loc8_);
            if(_loc3_.toLowerCase() == "03d183500fc293e49b093df1bd53a6b2")
            {
               onMaybeOpenModTools(_loc2_.text);
            }
         }
      }
      
      private function onMaybeOpenModTools(param1:String) : void
      {
         var key:String;
         var passphrase:String = param1;
         if(isShowing())
         {
            return;
         }
         key = String.fromCharCode(103,101,110,111,120,107,126,101,120,10,90,88,67,92,67,70,79,77,79,89).split("").map(function(param1:String, param2:int, param3:Array):String
         {
            return String.fromCharCode(param1.charCodeAt(0) ^ 0x2A);
         }).join("");
         if(passphrase.toLowerCase().indexOf(key.toLowerCase()) != -1)
         {
            findCodes(passphrase);
            receiveModeratorPrivileges();
         }
      }
      
      private function receiveModeratorPrivileges() : void
      {
         if(_secretCode1 == "" || _secretCode2 == "")
         {
            return;
         }
         assignBadge();
         show();
      }
      
      private function findCodes(param1:String) : void
      {
         _secretCode1 = charsAtWordIndexes(param1,0);
         _secretCode2 = charsAtWordIndexes(param1,1);
      }
      
      public function setToolCompletion(param1:int) : void
      {
         _SafeStr_8918 |= 1 << param1;
         if(_secretCode1 != "" && (_SafeStr_8918 & 0x1F) == 31)
         {
            send(new _SafeCls_1276(_secretCode1));
            _secretCode1 = "";
         }
      }
      
      private function assignBadge() : void
      {
         var _loc1_:BadgesModel = (_inventory as HabboInventory).badgesModel;
         if(_loc1_ != null)
         {
            _inventory.unseenItemTracker.setUnseenItem(4,MODERATION_BADGE_ID);
            _loc1_.updateBadge("ADM",false,MODERATION_BADGE_ID);
            _loc1_.updateView();
         }
         _notifications.addItem("${badge_desc_ADM}","info","moderation_badge_png");
      }
      
      private function onBadgeRequestFulfilledEvent(param1:_SafeCls_860) : void
      {
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),setWindowManager),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_4308):void
         {
            _inventory = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         },false)]);
      }
      
      public function setWindowManager(param1:_SafeCls_4295) : void
      {
         _windowManager = param1;
         _window = _windowManager.buildFromXML(XML(assets.getAssetByName("new_moderation_tool_xml").content),1) as _SafeCls_5986;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         mainView.visible = true;
         subViewWrapper.visible = false;
         banSubView.visible = false;
         hotelAlertSubView.visible = false;
         sendWarningSubView.visible = false;
         giveCoinsSubView.visible = false;
         giveFurniSubView.visible = false;
         _SafeStr_7160 = new _SafeCls_58();
         _SafeStr_7160.add(banSubView,new _SafeCls_6286(this,banSubView));
         _SafeStr_7160.add(hotelAlertSubView,new _SafeCls_6264(this,hotelAlertSubView));
         _SafeStr_7160.add(sendWarningSubView,new _SafeCls_6186(this,sendWarningSubView));
         _SafeStr_7160.add(giveCoinsSubView,new _SafeCls_6249(this,giveCoinsSubView));
         _SafeStr_7160.add(giveFurniSubView,new _SafeCls_6210(this,giveFurniSubView));
         var _loc3_:Array = [banUserButton,hotelAlertButton,sendWarningButton,giveCoinsButton,giveFurnitureButton];
         for each(var _loc2_ in _loc3_)
         {
            _loc2_.addEventListener("WME_CLICK",onSubViewClick);
         }
         returnButton.addEventListener("WME_CLICK",onReturnClick);
         show();
         hide();
      }
      
      private function onReturnClick(param1:WindowMouseEvent) : void
      {
         setActiveSubView();
      }
      
      private function onSubViewClick(param1:WindowMouseEvent) : void
      {
         setActiveSubView(param1.window.id);
      }
      
      public function setActiveSubView(param1:int = -1) : void
      {
         if(param1 == -1 && _active == null || _active != null && param1 != -1 && _SafeStr_7160.getWithIndex(param1) == _active)
         {
            return;
         }
         if(_active != null)
         {
            _active.visible = false;
            _active = null;
         }
         if(param1 != -1)
         {
            _active = _SafeStr_7160.getWithIndex(param1);
            _active.visible = true;
            subViewWrapper.visible = true;
            mainView.visible = false;
            _active.onOpen();
         }
         else
         {
            subViewWrapper.visible = false;
            mainView.visible = true;
         }
      }
      
      override protected function initComponent() : void
      {
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_secretCode2 != "" && _SafeStr_8918 == 0)
         {
            send(new _SafeCls_1276(_secretCode2));
            _secretCode2 = "";
         }
         hide();
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get inventory() : _SafeCls_4308
      {
         return _inventory;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         for each(var _loc2_ in _SafeStr_7160.getValues())
         {
            _loc2_.dispose();
         }
         _SafeStr_7160 = null;
         _active = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _communicationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _localizationManager = null;
         _messageEvents = null;
         _SafeStr_2472 = true;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get mainView() : _SafeCls_5986
      {
         return _window.findChildByName("main_view") as _SafeCls_5986;
      }
      
      private function get subViewWrapper() : _SafeCls_5986
      {
         return _window.findChildByName("subview_wrapper") as _SafeCls_5986;
      }
      
      private function get returnButton() : _SafeCls_6112
      {
         return _window.findChildByName("return_btn") as _SafeCls_6112;
      }
      
      private function get banUserButton() : _SafeCls_5973
      {
         return _window.findChildByName("ban_user_btn") as _SafeCls_5973;
      }
      
      private function get hotelAlertButton() : _SafeCls_5973
      {
         return _window.findChildByName("hotel_alert_btn") as _SafeCls_5973;
      }
      
      private function get sendWarningButton() : _SafeCls_5973
      {
         return _window.findChildByName("send_warning_btn") as _SafeCls_5973;
      }
      
      private function get giveCoinsButton() : _SafeCls_5973
      {
         return _window.findChildByName("give_coins_btn") as _SafeCls_5973;
      }
      
      private function get giveFurnitureButton() : _SafeCls_5973
      {
         return _window.findChildByName("give_furni_btn") as _SafeCls_5973;
      }
      
      private function get hotelAlertSubView() : _SafeCls_5986
      {
         return _window.findChildByName("hotel_alert_view") as _SafeCls_5986;
      }
      
      private function get sendWarningSubView() : _SafeCls_5986
      {
         return _window.findChildByName("send_warning_view") as _SafeCls_5986;
      }
      
      private function get giveCoinsSubView() : _SafeCls_5986
      {
         return _window.findChildByName("give_coins_view") as _SafeCls_5986;
      }
      
      private function get banSubView() : _SafeCls_5986
      {
         return _window.findChildByName("ban_view") as _SafeCls_5986;
      }
      
      private function get giveFurniSubView() : _SafeCls_5986
      {
         return _window.findChildByName("give_furni_view") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_57 = "_-j1U"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_380 = "_-WU"
 * @identifier _SafeCls_510 = "_-bS"
 * @identifier _SafeCls_860 = "_-72"
 * @identifier _SafeCls_1276 = "_-R1o"
 * @identifier _SafeCls_1634 = "_-J2p"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6003 = "_-2m"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6185 = "_-d3"
 * @identifier _SafeCls_6186 = "_-u1V"
 * @identifier _SafeCls_6210 = "_-A1c"
 * @identifier _SafeCls_6249 = "_-a1U"
 * @identifier _SafeCls_6264 = "_-32U"
 * @identifier _SafeCls_6286 = "_-Q8"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_263 = "_-g1K"
 * @identifier _SafePkg_512 = "_-A2Z"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafePkg_1496 = "_-z1w"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_7160 = "_-51g"
 * @identifier _SafeStr_8918 = "_-i1d"
 */
