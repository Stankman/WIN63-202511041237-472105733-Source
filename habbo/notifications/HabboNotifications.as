package com.sulake.habbo.notifications
{
   import _SafePkg_166._SafeCls_486;
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications.feed.NotificationController;
   import com.sulake.habbo.notifications.singular.SingularNotificationController;
   import com.sulake.habbo.notifications.utils.PetImageUtility;
   import com.sulake.habbo.notifications.utils.ProductImageUtility;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   
   public class HabboNotifications extends _SafeCls_54 implements _SafeCls_4763
   {
      
      private var _communication:_SafeCls_59;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _localization:_SafeCls_52;
      
      private var _inventory:_SafeCls_4308;
      
      private var _friendList:_SafeCls_4501;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolBar:IHabboToolbar;
      
      private var _SafeStr_7862:ProductImageUtility;
      
      private var _SafeStr_7847:PetImageUtility;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _habboHelp:IHabboHelp;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _SafeStr_8032:NotificationController;
      
      private var _SafeStr_8347:SingularNotificationController;
      
      private var _SafeStr_8657:_SafeCls_5969;
      
      private var _SafeStr_8412:Boolean;
      
      public function HabboNotifications(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_8412 = false;
      }
      
      public function get assetLibrary() : _SafeCls_55
      {
         return assets;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get toolBar() : IHabboToolbar
      {
         return _toolBar;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get singularController() : SingularNotificationController
      {
         return _SafeStr_8347;
      }
      
      public function get feedController() : NotificationController
      {
         return _SafeStr_8032;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_8412;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         _SafeStr_8412 = param1;
      }
      
      public function get productImageUtility() : ProductImageUtility
      {
         if(_roomEngine == null || _inventory == null)
         {
            return null;
         }
         if(_SafeStr_7862 == null)
         {
            _SafeStr_7862 = new ProductImageUtility(_roomEngine,_inventory);
         }
         return _SafeStr_7862;
      }
      
      public function get petImageUtility() : PetImageUtility
      {
         if(_roomEngine == null)
         {
            return null;
         }
         if(_SafeStr_7847 == null)
         {
            _SafeStr_7847 = new PetImageUtility(_roomEngine);
         }
         return _SafeStr_7847;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_4308):void
         {
            _inventory = param1;
         },false),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendList = param1;
         },false),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false,[{
            "type":"CATALOG_BUILDER_MEMBERSHIP_EXPIRED",
            "callback":onBuilderMembershipExpired
         },{
            "type":"CATALOG_BUILDER_MEMBERSHIP_IN_GRACE",
            "callback":onBuilderMembershipInGrace
         },{
            "type":"COLLECTIBLES_CLAIM_FAIL",
            "callback":onCollectiblesClaimFail
         },{
            "type":"COLLECTIBLE_CLAIM_SUCCESS",
            "callback":onCollectiblesClaimSuccess
         },{
            "type":"COLLECTIBLE_CLAIM_WAIT",
            "callback":onCollectiblesClaimWait
         },{
            "type":"COLLECTIBLES_MINT_FAIL",
            "callback":onCollectiblesMintFail
         },{
            "type":"COLLECTIBLES_MINT_SUCCESS",
            "callback":onCollectiblesMintSuccess
         }]),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolBar = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         }),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_8347 = new SingularNotificationController(this);
         _SafeStr_8657 = new _SafeCls_5969(this,_communication);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_8657 != null)
         {
            _SafeStr_8657.dispose();
            _SafeStr_8657 = null;
         }
         if(_SafeStr_8032 != null)
         {
            _SafeStr_8032.dispose();
            _SafeStr_8032 = null;
         }
         if(_SafeStr_7847 != null)
         {
            _SafeStr_7847.dispose();
            _SafeStr_7847 = null;
         }
         if(_SafeStr_7862 != null)
         {
            _SafeStr_7862.dispose();
            _SafeStr_7862 = null;
         }
         super.dispose();
      }
      
      public function activate() : void
      {
         if(_SafeStr_8032 != null)
         {
            _SafeStr_8032.setFeedEnabled(true);
         }
         _communication.connection.send(new _SafeCls_486());
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function addSongPlayingNotification(param1:String, param2:String) : void
      {
         _SafeStr_8347.addSongPlayingNotification(param1,param2);
      }
      
      public function addItem(param1:String, param2:String, param3:String = null, param4:String = null, param5:Array = null) : void
      {
         if(param3 != null)
         {
            var _loc6_:BitmapData = (assets.getAssetByName(param3).content as BitmapData).clone();
         }
         addItemWithBitmap(param1,param2,null,param4,param5);
      }
      
      public function addItemWithBitmap(param1:String, param2:String, param3:BitmapData = null, param4:String = null, param5:Array = null) : void
      {
         _SafeStr_8347.addItem(param1,param2,param3,null,null,param4,param5);
      }
      
      public function showNotification(param1:String, param2:_SafeCls_58 = null) : void
      {
         var _loc7_:Object = null;
         var _loc9_:String = null;
         var _loc6_:String = null;
         var _loc3_:Boolean = false;
         var _loc5_:String = null;
         if(param2 == null)
         {
            param2 = new _SafeCls_58();
         }
         var _loc4_:String = "notification." + param1;
         if(propertyExists(_loc4_))
         {
            _loc7_ = new JSONDecoder(getProperty(_loc4_),true).getValue();
            for(var _loc8_ in _loc7_)
            {
               param2[_loc8_] = _loc7_[_loc8_];
            }
         }
         if(param2["display"] == "BUBBLE")
         {
            _loc9_ = getNotificationPart(param2,param1,"message",true);
            _loc6_ = getNotificationPart(param2,param1,"linkUrl",false);
            _loc3_ = _loc6_ != null && _loc6_.substr(0,6) == "event:";
            _loc5_ = getNotificationImageUrl(param2,param1);
            _SafeStr_8347.addItem(_loc9_,"info",null,_loc5_,null,_loc3_ ? _loc6_.substr(6) : _loc6_);
         }
         else
         {
            new NotificationPopup(this,param1,param2);
         }
      }
      
      public function getNotificationPart(param1:_SafeCls_58, param2:String, param3:String, param4:Boolean) : String
      {
         var _loc5_:String = null;
         if(param1.hasKey(param3))
         {
            return param1.getValue(param3);
         }
         _loc5_ = ["notification",param2,param3].join(".");
         if(localization.hasLocalization(_loc5_) || param4)
         {
            return localization.getLocalizationWithParamMap(_loc5_,_loc5_,param1);
         }
         return null;
      }
      
      public function getNotificationImageUrl(param1:_SafeCls_58, param2:String) : String
      {
         var _loc3_:String = param1.getValue("image");
         if(_loc3_ == null)
         {
            _loc3_ = "${image.library.url}notifications/" + param2.replace(/\./g,"_") + ".png";
         }
         return _loc3_;
      }
      
      private function onBuilderMembershipInGrace(param1:CatalogEvent) : void
      {
         showNotification("builders_club.membership_in_grace",null);
      }
      
      private function onBuilderMembershipExpired(param1:CatalogEvent) : void
      {
         showNotification("builders_club.membership_expired",null);
      }
      
      private function onCollectiblesClaimFail(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.failed"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesClaimSuccess(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.success"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesClaimWait(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.wait"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesMintFail(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("shop.minting.failed"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesMintSuccess(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("shop.minting.success"),"info","icon_curator_stamp_large_png");
      }
      
      public function createLinkEvent(param1:String) : void
      {
         context.createLinkEvent(param1);
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_486 = "_-N1f"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_7847 = "_-aA"
 * @identifier _SafeStr_7862 = "_-12P"
 * @identifier _SafeStr_8032 = "_-2c"
 * @identifier _SafeStr_8347 = "_-C2w"
 * @identifier _SafeStr_8412 = "_-cI"
 * @identifier _SafeStr_8657 = "_-Hw"
 */
