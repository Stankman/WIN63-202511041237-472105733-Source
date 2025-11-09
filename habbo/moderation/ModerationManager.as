package com.sulake.habbo.moderation
{
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_1374._SafeCls_2090;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.friendbar.IHabboFriendBar;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendBar;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDNewModerationTool;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class ModerationManager extends _SafeCls_54 implements IHabboModeration
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _navigator:_SafeCls_4296;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _tracking:_SafeCls_4304;
      
      private var _friendBar:IHabboFriendBar;
      
      private var _SafeStr_9925:ModerationMessageHandler;
      
      private var _SafeStr_8213:IssueManager;
      
      private var _SafeStr_7968:StartPanelCtrl;
      
      private var _SafeStr_9852:WindowTracker;
      
      private var _initMsg:_SafeCls_2090;
      
      private var _SafeStr_9908:int;
      
      public function ModerationManager(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7968 = new StartPanelCtrl(this);
         _SafeStr_9852 = new WindowTracker();
         param1.attachComponent(new _SafeCls_6003(param1,param2,param3),[new IIDNewModerationTool()]);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _SafeCls_6092.setLocalizationManager(param1);
         }),new ComponentDependency(new IIDHabboFriendBar(),function(param1:IHabboFriendBar):void
         {
            _friendBar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(HabboComponentFlags.isRoomViewerMode(flags))
         {
            return;
         }
         _SafeStr_9925 = new ModerationMessageHandler(this);
         _SafeStr_8213 = new IssueManager(this);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7968 != null)
         {
            _SafeStr_7968.dispose();
            _SafeStr_7968 = null;
         }
         super.dispose();
      }
      
      public function userSelected(param1:int, param2:String) : void
      {
         _SafeCls_48.log("USER SELECTED: " + param1 + ", " + param2);
         this._SafeStr_7968.userSelected(param1,param2);
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get issueManager() : IssueManager
      {
         return _SafeStr_8213;
      }
      
      public function get connection() : IConnection
      {
         return _communication.connection;
      }
      
      public function get startPanel() : StartPanelCtrl
      {
         return _SafeStr_7968;
      }
      
      public function get initMsg() : _SafeCls_2090
      {
         return _initMsg;
      }
      
      public function get messageHandler() : ModerationMessageHandler
      {
         return _SafeStr_9925;
      }
      
      public function get windowTracker() : WindowTracker
      {
         return _SafeStr_9852;
      }
      
      public function get currentFlatId() : int
      {
         return _SafeStr_9908;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function set initMsg(param1:_SafeCls_2090) : void
      {
         _initMsg = param1;
      }
      
      public function set currentFlatId(param1:int) : void
      {
         _SafeStr_9908 = param1;
      }
      
      public function get isModerator() : Boolean
      {
         return _sessionDataManager.hasSecurity(5);
      }
      
      public function getXmlWindow(param1:String, param2:String = "_xml", param3:int = 1) : _SafeCls_5959
      {
         var _loc6_:IAsset = null;
         var _loc4_:XmlAsset = null;
         var _loc5_:_SafeCls_5959 = null;
         try
         {
            _loc6_ = assets.getAssetByName(param1 + param2);
            _loc4_ = XmlAsset(_loc6_);
            _loc5_ = _windowManager.buildFromXML(XML(_loc4_.content),param3);
         }
         catch(e:Error)
         {
         }
         return _loc5_;
      }
      
      public function openHkPage(param1:String, param2:String) : void
      {
         var _loc4_:String = getProperty(param1);
         var _loc5_:String = _loc4_ + param2;
         HabboWebTools.navigateToURL(_loc5_,"housekeeping");
      }
      
      public function goToRoom(param1:int) : void
      {
         _navigator.goToPrivateRoom(param1);
      }
      
      public function openThread(param1:int, param2:int) : void
      {
         context.createLinkEvent("groupforum/" + param1 + "/" + param2);
      }
      
      public function openThreadMessage(param1:int, param2:int, param3:int) : void
      {
         context.createLinkEvent("groupforum/" + param1 + "/" + param2 + "/" + param3);
      }
      
      internal function logEvent(param1:String, param2:String) : void
      {
         if(_tracking != null)
         {
            _tracking.trackEventLog("Moderation",param2,param1);
         }
      }
      
      internal function trackGoogle(param1:String, param2:int = -1) : void
      {
         if(_tracking != null)
         {
            _tracking.trackGoogle("moderationManager",param1,param2);
         }
      }
      
      public function set cfhTopics(param1:Vector.<_SafeCls_2072>) : void
      {
         _SafeStr_8213.setCfhTopics(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_2090 = "_-927"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6003 = "_-2m"
 * @identifier _SafeCls_6092 = "_-412"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_7968 = "_-Jj"
 * @identifier _SafeStr_8213 = "_-Xs"
 * @identifier _SafeStr_9852 = "_-k1u"
 * @identifier _SafeStr_9908 = "_-no"
 * @identifier _SafeStr_9925 = "_-B1j"
 */
