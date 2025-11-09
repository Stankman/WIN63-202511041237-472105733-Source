package com.sulake.habbo.catalog
{
   import _SafePkg_215.GetSnowWarGameTokensOfferComposer;
   import _SafePkg_215.PurchaseSnowWarGameTokensOfferComposer;
   import _SafePkg_215._SafeCls_687;
   import _SafePkg_215._SafeCls_1050;
   import _SafePkg_215._SafeCls_580;
   import _SafePkg_215._SafeCls_994;
   import _SafePkg_215._SafeCls_676;
   import _SafePkg_215._SafeCls_1047;
   import _SafePkg_215._SafeCls_667;
   import _SafePkg_215._SafeCls_764;
   import _SafePkg_215._SafeCls_214;
   import _SafePkg_215._SafeCls_1076;
   import _SafePkg_215._SafeCls_1142;
   import _SafePkg_215._SafeCls_1179;
   import _SafePkg_215._SafeCls_1077;
   import _SafePkg_215._SafeCls_383;
   import _SafePkg_215._SafeCls_609;
   import _SafePkg_215._SafeCls_1082;
   import _SafePkg_215._SafeCls_1135;
   import _SafePkg_215._SafeCls_1316;
   import _SafePkg_215._SafeCls_686;
   import _SafePkg_215._SafeCls_542;
   import _SafePkg_168.SnowWarGameTokensMessageEvent;
   import _SafePkg_168._SafeCls_1249;
   import _SafePkg_168._SafeCls_1212;
   import _SafePkg_168._SafeCls_853;
   import _SafePkg_168._SafeCls_346;
   import _SafePkg_168._SafeCls_982;
   import _SafePkg_168._SafeCls_365;
   import _SafePkg_168._SafeCls_978;
   import _SafePkg_168._SafeCls_924;
   import _SafePkg_168._SafeCls_788;
   import _SafePkg_168._SafeCls_401;
   import _SafePkg_168._SafeCls_1095;
   import _SafePkg_168._SafeCls_1178;
   import _SafePkg_168._SafeCls_1811;
   import _SafePkg_168._SafeCls_298;
   import _SafePkg_168._SafeCls_989;
   import _SafePkg_168._SafeCls_1204;
   import _SafePkg_168._SafeCls_868;
   import _SafePkg_168._SafeCls_202;
   import _SafePkg_168._SafeCls_1064;
   import _SafePkg_168._SafeCls_377;
   import _SafePkg_168._SafeCls_418;
   import _SafePkg_168._SafeCls_1958;
   import _SafePkg_168._SafeCls_1990;
   import _SafePkg_168._SafeCls_2042;
   import _SafePkg_168._SafeCls_241;
   import _SafePkg_168._SafeCls_1006;
   import _SafePkg_162._SafeCls_766;
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_162._SafeCls_724;
   import _SafePkg_166._SafeCls_427;
   import _SafePkg_1348._SafeCls_1347;
   import _SafePkg_1348._SafeCls_1828;
   import _SafePkg_1348._SafeCls_1750;
   import _SafePkg_170._SafeCls_508;
   import _SafePkg_170._SafeCls_169;
   import _SafePkg_170._SafeCls_555;
   import _SafePkg_170._SafeCls_1221;
   import _SafePkg_170._SafeCls_995;
   import _SafePkg_170._SafeCls_550;
   import _SafePkg_385._SafeCls_1187;
   import _SafePkg_1454._SafeCls_1453;
   import _SafePkg_1357._SafeCls_1616;
   import _SafePkg_1357._SafeCls_1651;
   import _SafePkg_222._SafeCls_1131;
   import _SafePkg_222._SafeCls_402;
   import _SafePkg_222._SafeCls_803;
   import _SafePkg_554._SafeCls_1113;
   import _SafePkg_554._SafeCls_553;
   import _SafePkg_554._SafeCls_955;
   import _SafePkg_616._SafeCls_615;
   import _SafePkg_184._SafeCls_839;
   import _SafePkg_309._SafeCls_1109;
   import _SafePkg_309._SafeCls_1188;
   import _SafePkg_1351.SnowWarGameTokenOffer;
   import _SafePkg_1351.SnowWarGameTokensMessageParser;
   import _SafePkg_1351._SafeCls_1902;
   import _SafePkg_1351._SafeCls_1501;
   import _SafePkg_1351._SafeCls_1880;
   import _SafePkg_1351._SafeCls_1782;
   import _SafePkg_1351._SafeCls_1355;
   import _SafePkg_1351._SafeCls_1577;
   import _SafePkg_1351._SafeCls_1580;
   import _SafePkg_1351._SafeCls_1667;
   import _SafePkg_1351._SafeCls_1554;
   import _SafePkg_1351._SafeCls_1350;
   import _SafePkg_1351._SafeCls_1656;
   import _SafePkg_1351._SafeCls_1650;
   import _SafePkg_573._SafeCls_1271;
   import _SafePkg_573._SafeCls_572;
   import _SafePkg_573._SafeCls_1220;
   import _SafePkg_355._SafeCls_354;
   import _SafePkg_355._SafeCls_1098;
   import _SafePkg_355._SafeCls_1128;
   import _SafePkg_355._SafeCls_716;
   import _SafePkg_355._SafeCls_1292;
   import _SafePkg_355._SafeCls_809;
   import _SafePkg_355._SafeCls_585;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_232._SafeCls_408;
   import _SafePkg_232._SafeCls_627;
   import _SafePkg_1410._SafeCls_1409;
   import _SafePkg_1410._SafeCls_1737;
   import _SafePkg_1410._SafeCls_1929;
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_4384;
   import com.sulake.habbo.catalog.club.ClubBuyController;
   import com.sulake.habbo.catalog.club.ClubBuyOfferData;
   import com.sulake.habbo.catalog.club.ClubExtendController;
   import com.sulake.habbo.catalog.club.ClubGiftController;
   import com.sulake.habbo.catalog.clubcenter.HabboClubCenter;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles._SafeCls_6099;
   import com.sulake.habbo.catalog.collectibles.tabs.MintTokenPurchaseOffer;
   import com.sulake.habbo.catalog.collectibles.tabs.NftStorePurchaseOffer;
   import com.sulake.habbo.catalog.earnings.EarningsController;
   import com.sulake.habbo.catalog.earnings._SafeCls_5999;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.catalog.event.CatalogUserEvent;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.marketplace.IMarketPlace;
   import com.sulake.habbo.catalog.marketplace.MarketPlaceLogic;
   import com.sulake.habbo.catalog.marketplace._SafeCls_6073;
   import com.sulake.habbo.catalog.navigation.CatalogNavigator;
   import com.sulake.habbo.catalog.navigation.RequestedPage;
   import com.sulake.habbo.catalog.navigation._SafeCls_6031;
   import com.sulake.habbo.catalog.navigation._SafeCls_5957;
   import com.sulake.habbo.catalog.navigation.events.CatalogFurniPurchaseEvent;
   import com.sulake.habbo.catalog.offers.IOfferCenter;
   import com.sulake.habbo.catalog.offers.IOfferExtension;
   import com.sulake.habbo.catalog.offers.OfferCenter;
   import com.sulake.habbo.catalog.purchase.GiftWrappingConfiguration;
   import com.sulake.habbo.catalog.purchase.PlacedObjectPurchaseData;
   import com.sulake.habbo.catalog.purchase.PurchaseConfirmationDialog;
   import com.sulake.habbo.catalog.purchase.RentConfirmationWindow;
   import com.sulake.habbo.catalog.purchase.RoomAdPurchaseData;
   import com.sulake.habbo.catalog.purse.Purse;
   import com.sulake.habbo.catalog.purse.PurseEvent;
   import com.sulake.habbo.catalog.purse.PurseUpdateEvent;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.catalog.recycler.RecyclerLogic;
   import com.sulake.habbo.catalog.special_items_display.SpecialItemsController;
   import com.sulake.habbo.catalog.targetedoffers.OfferController;
   import com.sulake.habbo.catalog.viewer.CatalogViewer;
   import com.sulake.habbo.catalog.viewer.GameTokensOffer;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.PageLocalization;
   import com.sulake.habbo.catalog.viewer.Product;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6060;
   import com.sulake.habbo.catalog.viewer._SafeCls_6078;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetApproveNameResultEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBuilderSubscriptionUpdatedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetRoomChangedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSellablePetPalettesEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1831;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1812;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1411;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendbar.events.FriendBarSelectionEvent;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.groups.events.GuildSettingsChangedInManageEvent;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.quest._SafeCls_4726;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectPlacedEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectPlacedOnUserEvent;
   import com.sulake.habbo.room.object.data._SafeCls_2044;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.furniture._SafeCls_4307;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.session.product._SafeCls_4306;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import com.sulake.iid.*;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.utils.Vector3d;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboCatalog extends _SafeCls_54 implements IHabboCatalog, _SafeCls_4306, _SafeCls_75, ILinkEventTracker, _SafeCls_4307
   {
      
      public static const GET_SNOWWAR_TOKENS:String = "GET_SNOWWAR_TOKENS";
      
      public static const GET_SNOWWAR_TOKENS2:String = "GET_SNOWWAR_TOKENS2";
      
      public static const GET_SNOWWAR_TOKENS3:String = "GET_SNOWWAR_TOKENS3";
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const MAX_SEARCH_RESULTS_LENGTH:uint = 200;
      
      private static const NO_KNOWN_OFFER:int = -1;
      
      private static const DEFAULT_VIEW_LOCATION:Point = new Point(100,20);
      
      private static const DEFAULT_VIEW_LOCATION_LARGE:Point = new Point(100,5);
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _toolbar:IHabboToolbar;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _SafeStr_7276:IRoomSession;
      
      private var _localization:_SafeCls_52;
      
      private var _notifications:_SafeCls_4763;
      
      private var _inventory:_SafeCls_4308;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _friendList:_SafeCls_4501;
      
      private var _newNavigator:IHabboNewNavigator;
      
      private var _avatarEditor:_SafeCls_4384;
      
      private var _questEngine:_SafeCls_4726;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _SafeStr_8171:VideoOfferManager;
      
      private var _SafeStr_2186:Boolean = false;
      
      private var _SafeStr_8731:Boolean = false;
      
      private var _SafeStr_9006:Boolean = false;
      
      private var _SafeStr_6611:CatalogViewer;
      
      private var _catalogNavigators:Dictionary;
      
      private var _SafeStr_6641:Purse;
      
      private var _SafeStr_6670:RecyclerLogic;
      
      private var _SafeStr_6731:IMarketPlace;
      
      private var _SafeStr_6560:_SafeCls_5986;
      
      private var _SafeStr_6584:PurchaseConfirmationDialog;
      
      private var _SafeStr_9391:String;
      
      private var _SafeStr_8540:Boolean;
      
      private var _SafeStr_9792:Boolean = true;
      
      private var _SafeStr_9037:Boolean = false;
      
      private var _SafeStr_9797:GiftWrappingConfiguration;
      
      private var _SafeStr_8398:ClubGiftController;
      
      private var _SafeStr_7268:ClubBuyController;
      
      private var _SafeStr_7446:ClubExtendController;
      
      private var _SafeStr_7564:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_6991:Boolean = false;
      
      private var _offerInFurniPlacing:_SafeCls_5979;
      
      private var _offerPlacingCallbackReceiver:_SafeCls_6078;
      
      private var _SafeStr_6644:PlacedObjectPurchaseData;
      
      private var _SafeStr_2974:Boolean;
      
      private var _SafeStr_9620:Boolean;
      
      private var _SafeStr_6732:RoomPreviewer;
      
      private var _SafeStr_7144:GuildMembershipsController;
      
      private var _SafeStr_8492:OfferController;
      
      private var _utils:HabboCatalogUtils;
      
      private var _SafeStr_8126:Boolean = false;
      
      private var _SafeStr_7334:String = null;
      
      private var _SafeStr_7329:GameTokensOffer;
      
      private var _SafeStr_7310:GameTokensOffer;
      
      private var _SafeStr_7289:GameTokensOffer;
      
      private var _bundleDiscountRuleset:_SafeCls_1958 = null;
      
      private var _SafeStr_7014:RequestedPage;
      
      private var _SafeStr_9114:int;
      
      private var _SafeStr_6856:RoomAdPurchaseData;
      
      private var _SafeStr_7994:RentConfirmationWindow;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_2773:String = "NORMAL";
      
      private var _SafeStr_6987:Vector.<_SafeCls_5982>;
      
      private var _frontPageItems:Vector.<_SafeCls_1990>;
      
      private var _SafeStr_7710:Timer;
      
      private var _SafeStr_9299:Dictionary;
      
      private var _SafeStr_9849:Boolean;
      
      private var _SafeStr_9409:int = -1;
      
      private var _SafeStr_9395:int;
      
      private var _SafeStr_9868:int;
      
      private var _SafeStr_8811:int;
      
      private var _SafeStr_9332:int;
      
      private var _builderMembershipUpdateTime:int;
      
      private var _builderMembershipDisplayUpdateTime:int;
      
      private var _SafeStr_9068:Boolean;
      
      private var _SafeStr_8965:Boolean;
      
      private var _offerCenter:OfferCenter;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_9305:SpecialItemsController;
      
      private var _SafeStr_9274:EarningsController;
      
      public function HabboCatalog(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6641 = new Purse();
         _utils = new HabboCatalogUtils(this);
         registerUpdateReceiver(this,1);
         _SafeStr_7014 = new RequestedPage();
         param1.attachComponent(new HabboClubCenter(param1,0,param3),[new IIDHabboClubCenter()]);
         _SafeStr_9274 = new EarningsController(param1,0,param3);
         param1.attachComponent(_SafeStr_9274,[new IIDVaultController()]);
         _SafeStr_6677 = new CollectiblesController(param1,0,param3);
         param1.attachComponent(_SafeStr_6677,[new IIDCollectiblesController()]);
         _SafeStr_9305 = new SpecialItemsController(param1,0,param3);
         param1.attachComponent(_SafeStr_9305,[new IIDSpecialItemsController()]);
      }
      
      public static function setElementImageCentered(param1:_SafeCls_5959, param2:BitmapData, param3:int = 0) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(param1.disposed)
         {
            return;
         }
         var _loc8_:int = param3 > 0 ? param3 : param1.height;
         var _loc5_:int = (param1.width - param2.width) / 2;
         var _loc6_:int = (_loc8_ - param2.height) / 2;
         if(param1 as _SafeCls_6139 != null)
         {
            var _loc7_:_SafeCls_6139 = _SafeCls_6139(param1);
            if(_loc7_.bitmap == null || param3 > 0)
            {
               null.bitmap = new BitmapData(param1.width,_loc8_,true,16777215);
            }
            null.bitmap.fillRect(null.bitmap.rect,16777215);
            null.bitmap.copyPixels(param2,param2.rect,new Point(_loc5_,_loc6_),null,null,false);
            param1.invalidate();
         }
         else if(param1 as _SafeCls_6051 != null)
         {
            var _loc4_:_SafeCls_6051 = _SafeCls_6051(param1);
            _loc4_.setDisplayObject(new Bitmap(param2));
            param1.invalidate();
         }
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get connection() : IConnection
      {
         return _communication.connection;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get giftWrappingConfiguration() : GiftWrappingConfiguration
      {
         return _SafeStr_9797;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function get roomPreviewer() : RoomPreviewer
      {
         if(_SafeStr_6732 == null)
         {
            initializeRoomPreviewer();
         }
         return _SafeStr_6732;
      }
      
      public function get navigator() : _SafeCls_4296
      {
         return _newNavigator.legacyNavigator;
      }
      
      public function get utils() : HabboCatalogUtils
      {
         return _utils;
      }
      
      public function get questEngine() : _SafeCls_4726
      {
         return _questEngine;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get videoOffers() : IVideoOfferManager
      {
         return _SafeStr_8171;
      }
      
      public function get frontPageItems() : Vector.<_SafeCls_1990>
      {
         return _frontPageItems;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         }]),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         },false),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REOE_PLACED",
            "callback":onObjectPlacedInRoom
         },{
            "type":"REOE_PLACED_ON_USER",
            "callback":onObjectPlaceOnUser
         },{
            "type":"REOE_SELECTED",
            "callback":onObjectSelected
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         },false),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_4308):void
         {
            _inventory = param1;
         },false),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         },false),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         },false),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false,[{
            "type":"RSE_STARTED",
            "callback":onRoomSessionEvent
         },{
            "type":"RSE_ENDED",
            "callback":onRoomSessionEvent
         }]),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendList = param1;
         },false),new ComponentDependency(new IIDHabboNewNavigator(),function(param1:IHabboNewNavigator):void
         {
            _newNavigator = param1;
         },false),new ComponentDependency(new IIDHabboFriendBar(),null,false,[{
            "type":"FBVE_FRIEND_SELECTED",
            "callback":onFriendBarSelectionEvent
         }]),new ComponentDependency(new IIDHabboGroupsManager(),null,false,[{
            "type":"GSCIME_GUILD_VISUAL_SETTINGS_CHANGED",
            "callback":onGuildVisualSettingsChanged
         }]),new ComponentDependency(new IIDHabboAvatarEditor(),function(param1:_SafeCls_4384):void
         {
            _avatarEditor = param1;
         },false),new ComponentDependency(new IIDHabboQuestEngine(),function(param1:_SafeCls_4726):void
         {
            _questEngine = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_809(onMarketPlaceOffers));
         addMessageEvent(new _SafeCls_1064(onPurchaseNotAllowed));
         addMessageEvent(new _SafeCls_1095(onClubGiftInfo));
         addMessageEvent(new _SafeCls_1292(onMarketPlaceBuyResult));
         addMessageEvent(new _SafeCls_365(onSellablePalettes));
         addMessageEvent(new _SafeCls_1271(onRecyclerPrizes));
         addMessageEvent(new _SafeCls_1098(onMarketplaceMakeOfferResult));
         addMessageEvent(new _SafeCls_803(onNftStorePurchase));
         addMessageEvent(new _SafeCls_982(onCatalogPublished));
         addMessageEvent(new _SafeCls_354(onMarketplaceConfiguration));
         addMessageEvent(new SnowWarGameTokensMessageEvent(onSnowWarGameTokenOffer));
         addMessageEvent(new _SafeCls_1220(onRecyclerStatus));
         addMessageEvent(new _SafeCls_346(onVoucherRedeemOk));
         addMessageEvent(new _SafeCls_766(onGuildMemberships));
         addMessageEvent(new _SafeCls_408(onActivityPoints));
         addMessageEvent(new _SafeCls_716(onMarketPlaceOwnOffers));
         addMessageEvent(new _SafeCls_202(onBuildersClubFurniCount));
         addMessageEvent(new _SafeCls_1204(onLtdRaffleResult));
         addMessageEvent(new _SafeCls_627(onActivityPointNotification));
         addMessageEvent(new _SafeCls_788(onHabboClubOffers));
         addMessageEvent(new _SafeCls_402(onEmeraldBalance));
         addMessageEvent(new _SafeCls_377(onCatalogIndex));
         addMessageEvent(new _SafeCls_1131(onSilverBalance));
         addMessageEvent(new _SafeCls_418(onGiftWrappingConfiguration));
         addMessageEvent(new _SafeCls_853(onNotEnoughBalance));
         addMessageEvent(new _SafeCls_1006(onProductOffer));
         addMessageEvent(new _SafeCls_241(onBuildersClubSubscriptionStatus));
         addMessageEvent(new _SafeCls_1212(onLtdRaffleEntered));
         addMessageEvent(new _SafeCls_572(onRecyclerFinished));
         addMessageEvent(new _SafeCls_924(onGiftReceiverNotFound));
         addMessageEvent(new _SafeCls_615(onCreditBalance));
         addMessageEvent(new _SafeCls_868(onVoucherRedeemError));
         addMessageEvent(new _SafeCls_1128(onMarketPlaceCancelResult));
         addMessageEvent(new _SafeCls_585(onMarketplaceItemStats));
         addMessageEvent(new _SafeCls_816(onRoomExit));
         addMessageEvent(new _SafeCls_1178(onPurchaseOK));
         addMessageEvent(new _SafeCls_989(onBundleDiscountRulesetMessageEvent));
         addMessageEvent(new _SafeCls_298(onPurchaseError));
         addMessageEvent(new _SafeCls_1269(onSubscriptionInfo));
         addMessageEvent(new _SafeCls_978(onHabboClubExtendOffer));
         addMessageEvent(new _SafeCls_1249(onCatalogPage));
         addMessageEvent(new _SafeCls_724(onApproveNameResult));
         addMessageEvent(new _SafeCls_401(onLimitedEditionSoldOut));
         context.addLinkEventTracker(this);
         _sessionDataManager.loadProductData(this);
         _SafeStr_9620 = isNewItemsNotificationEnabled();
         _SafeStr_8171 = new VideoOfferManager(this);
         _SafeStr_8492 = new OfferController(this);
         _SafeStr_6987 = _sessionDataManager.getFurniData(this);
         _SafeStr_9299 = null;
      }
      
      private function onLtdRaffleResult(param1:_SafeCls_1204) : void
      {
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.ltdRaffleEnded();
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
         var _loc2_:_SafeCls_1656 = param1.getParser() as _SafeCls_1656;
         var _loc4_:String = "notification.raffle." + (_loc2_.hasWon ? "won" : "lost");
         var _loc3_:String = _localization.getLocalization(_loc4_,_loc4_);
         _notifications.addItem(_loc3_,"ltd");
      }
      
      private function onLtdRaffleEntered(param1:_SafeCls_1212) : void
      {
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.ltdRaffleStarted();
         }
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         removeUpdateReceiver(this);
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         if(_SafeStr_8171)
         {
            _SafeStr_8171.dispose();
            _SafeStr_8171 = null;
         }
         if(_offerCenter != null)
         {
            _offerCenter.dispose();
            _offerCenter = null;
         }
         reset(true);
         context.removeLinkEventTracker(this);
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
         if(_SafeStr_6670 != null)
         {
            _SafeStr_6670.dispose();
            _SafeStr_6670 = null;
         }
         _SafeStr_6641 = null;
         _SafeStr_6731 = null;
         if(_SafeStr_7268 != null)
         {
            _SafeStr_7268.dispose();
            _SafeStr_7268 = null;
         }
         if(_SafeStr_7446 != null)
         {
            _SafeStr_7446.dispose();
            _SafeStr_7446 = null;
         }
         if(_SafeStr_7564 != null)
         {
            _SafeStr_7564.dispose();
            _SafeStr_7564 = null;
         }
         _SafeStr_7276 = null;
         if(_SafeStr_7994 != null)
         {
            _SafeStr_7994.dispose();
            _SafeStr_7994 = null;
         }
         resetPlacedOfferData();
         _SafeStr_6991 = false;
         _offerPlacingCallbackReceiver = null;
         if(_SafeStr_6732 != null)
         {
            _SafeStr_6732.dispose();
            _SafeStr_6732 = null;
         }
         if(_SafeStr_7144 != null)
         {
            _SafeStr_7144.dispose();
            _SafeStr_7144 = null;
         }
         if(_utils != null)
         {
            _utils.dispose();
            _utils = null;
         }
         disposeSnowWarTokens();
         if(_SafeStr_7014)
         {
            _SafeStr_7014 = null;
         }
         if(_SafeStr_8492)
         {
            _SafeStr_8492.dispose();
            _SafeStr_8492 = null;
         }
         super.dispose();
      }
      
      private function disposeSnowWarTokens() : void
      {
         if(_SafeStr_7329 != null)
         {
            _SafeStr_7329.dispose();
            _SafeStr_7329 = null;
         }
         if(_SafeStr_7310 != null)
         {
            _SafeStr_7310.dispose();
            _SafeStr_7310 = null;
         }
         if(_SafeStr_7289 != null)
         {
            _SafeStr_7289.dispose();
            _SafeStr_7289 = null;
         }
      }
      
      private function init() : Boolean
      {
         if(!_SafeStr_2186 && _SafeStr_8731)
         {
            if(_SafeStr_9006)
            {
               refreshFurniData();
            }
            createMainWindow();
            createCatalogNavigators();
            createCatalogViewer();
            _SafeStr_2186 = true;
            updatePurse();
            createRecycler();
            createMarketPlace();
            createClubGiftController();
            getGiftWrappingConfiguration();
            createClubBuyController();
            createClubExtendController();
            createGroupMembershipsController();
            initBundleDiscounts();
            events.dispatchEvent(new CatalogEvent("CATALOG_INITIALIZED"));
            send(new _SafeCls_214());
            return true;
         }
         return false;
      }
      
      private function reset(param1:Boolean = false) : void
      {
         _SafeStr_2186 = false;
         if(_SafeStr_6611 != null)
         {
            _SafeStr_6611.dispose();
            _SafeStr_6611 = null;
         }
         if(_catalogNavigators != null)
         {
            for each(var _loc3_ in _catalogNavigators)
            {
               _loc3_.dispose();
            }
            _catalogNavigators = null;
         }
         if(_SafeStr_6560 != null)
         {
            _SafeStr_6560.dispose();
            _SafeStr_6560 = null;
         }
         if(!param1)
         {
            if(_sessionDataManager == null)
            {
               _SafeCls_114.crash("Could not reload product data after reset() because _sessionDataManager was null",7);
               return;
            }
            var _loc2_:Boolean = _sessionDataManager.loadProductData(this);
            events.dispatchEvent(new CatalogEvent("CATALOG_NOT_READY"));
         }
      }
      
      private function send(param1:IMessageComposer) : void
      {
         if(connection == null)
         {
            return;
         }
         connection.send(param1);
      }
      
      public function loadCatalogPage(param1:int, param2:int, param3:String) : void
      {
         isBusy = true;
         _SafeStr_9114 = param1;
         send(new _SafeCls_1179(param1,param2,param3));
      }
      
      public function purchaseGameTokensOffer(param1:String) : void
      {
         if(param1 == "GET_SNOWWAR_TOKENS" && _SafeStr_7329)
         {
            send(new PurchaseSnowWarGameTokensOfferComposer(_SafeStr_7329.offerId));
         }
         else if(param1 == "GET_SNOWWAR_TOKENS2" && _SafeStr_7310)
         {
            send(new PurchaseSnowWarGameTokensOfferComposer(_SafeStr_7310.offerId));
         }
         else if(param1 == "GET_SNOWWAR_TOKENS3" && _SafeStr_7289)
         {
            send(new PurchaseSnowWarGameTokensOfferComposer(_SafeStr_7289.offerId));
         }
      }
      
      public function purchaseMintTokens(param1:int, param2:String) : void
      {
         send(new _SafeCls_1188(param1,param2));
      }
      
      public function purchaseNftOffer(param1:String, param2:String) : void
      {
         send(new _SafeCls_1109(param1,param2));
      }
      
      public function purchaseOffer(param1:int, param2:String = "", param3:int = 1) : void
      {
         var _loc5_:_SafeCls_5957 = getCatalogNavigator("NORMAL");
         if(_loc5_ != null)
         {
            var _loc4_:Vector.<_SafeCls_6031> = _loc5_.getNodesByOfferId(param1,true);
            if(_loc4_ != null)
            {
               purchaseProduct(undefined[0].pageId,param1,param2,param3);
            }
         }
      }
      
      public function purchaseProduct(param1:int, param2:int, param3:String = "", param4:int = 1) : void
      {
         if(roomAdPurchaseData == null || roomAdPurchaseData.offerId != param2)
         {
            send(new _SafeCls_1050(param1,param2,param3,param4));
         }
         else
         {
            if(_SafeStr_6856.extended && _SafeStr_6856.expirationTime.getTime() < new Date().getTime())
            {
               _SafeStr_6856.extended = false;
            }
            send(new _SafeCls_667(param1,param2,roomAdPurchaseData.flatId,roomAdPurchaseData.name,roomAdPurchaseData.extended,roomAdPurchaseData.description,roomAdPurchaseData.categoryId));
         }
      }
      
      public function purchaseVipMembershipExtension(param1:int) : void
      {
         send(new _SafeCls_1142(param1));
      }
      
      public function purchaseBasicMembershipExtension(param1:int) : void
      {
         send(new _SafeCls_764(param1));
      }
      
      public function purchaseProductAsGift(param1:int, param2:int, param3:String, param4:String, param5:String, param6:int, param7:int, param8:int, param9:Boolean = false) : void
      {
         send(new _SafeCls_1135(param1,param2,param3,param4,param5,param6,param7,param8,param9));
      }
      
      public function get roomAdPurchaseData() : RoomAdPurchaseData
      {
         return _SafeStr_6856;
      }
      
      public function set roomAdPurchaseData(param1:RoomAdPurchaseData) : void
      {
         _SafeStr_6856 = param1;
      }
      
      public function approveName(param1:String, param2:int) : void
      {
         send(new _SafeCls_427(param1,param2));
      }
      
      public function getRecyclerStatus() : void
      {
         send(new _SafeCls_553());
      }
      
      public function getRecyclerPrizes() : void
      {
         send(new _SafeCls_1113());
      }
      
      public function sendRecycleItems(param1:Array) : void
      {
         send(new _SafeCls_955(param1));
      }
      
      public function set giftReceiver(param1:String) : void
      {
         _SafeStr_9391 = param1;
      }
      
      public function getSeasonalCurrencyActivityPointType() : int
      {
         return getInteger("seasonalcurrencyindicator.currency",1);
      }
      
      public function showPurchaseConfirmation(param1:_SafeCls_5979, param2:int, param3:String = "", param4:int = 1, param5:IStuffData = null, param6:String = null, param7:Boolean = true, param8:BitmapData = null) : void
      {
         var _loc11_:Array = null;
         var _loc9_:* = null;
         var _loc13_:_SafeCls_6031 = null;
         if(param2 == -12345678)
         {
            var _loc14_:Vector.<_SafeCls_6031> = currentCatalogNavigator.getNodesByOfferId(param1.offerId,true);
            if(_loc14_ != null)
            {
               param2 = int(undefined[0].pageId);
            }
         }
         _SafeCls_48.log("buy: " + [param4,param1.offerId,param3]);
         var _loc12_:int = param1.priceInCredits;
         var _loc15_:int = param1.priceInActivityPoints;
         if(multiplePurchaseEnabled)
         {
            _loc12_ = _utils.calculateBundlePrice(true,param1.priceInCredits,param4);
            _loc15_ = _utils.calculateBundlePrice(true,param1.priceInActivityPoints,param4);
         }
         var _loc10_:* = param1 is GameTokensOffer;
         if(_loc12_ > 0 && _loc12_ > _SafeStr_6641.credits && !_loc10_)
         {
            showNotEnoughCreditsAlert();
            return;
         }
         if(_loc15_ > 0 && _loc15_ > _SafeStr_6641.getActivityPointsForType(param1.activityPointType) && !_loc10_)
         {
            showNotEnoughActivityPointsAlert(param1.activityPointType);
            return;
         }
         if(param1 is Offer || _SafeStr_8540 || param1 is GameTokensOffer || param1 is MintTokenPurchaseOffer || param1 is NftStorePurchaseOffer)
         {
            if(_SafeStr_6584 == null || _SafeStr_6584.disposed)
            {
               _SafeStr_6584 = new PurchaseConfirmationDialog(_localization,assets);
            }
            _loc11_ = [];
            if(_friendList != null)
            {
               _loc11_ = _friendList.getFriendNames();
            }
            _loc9_ = param6;
            if(_loc9_ == null)
            {
               if(_SafeStr_9391 != null)
               {
                  _loc9_ = _SafeStr_9391;
               }
            }
            _SafeStr_6584.showOffer(this,_roomEngine,param1,param2,param3,param4,param5,_loc11_,_loc9_,param8);
         }
         else if(param1 is ClubBuyOfferData)
         {
            if(param2 == -1)
            {
               _loc13_ = currentCatalogNavigator.getNodeByName("hc_membership");
               if(_loc13_ != null)
               {
                  param2 = _loc13_.pageId;
               }
            }
            if(param2 >= 0)
            {
               _SafeStr_7268.showConfirmation(param1 as ClubBuyOfferData,param2);
            }
         }
         if(_SafeStr_8540)
         {
            _SafeStr_8540 = false;
            _SafeStr_6584.turnIntoGifting();
         }
      }
      
      public function purchaseWillBeGift(param1:Boolean) : void
      {
         _SafeStr_8540 = param1;
      }
      
      private function initializeRoomPreviewer() : void
      {
         if(_roomEngine != null && _roomEngine.isInitialized && getBoolean("catalog.furniture.animation"))
         {
            if(_SafeStr_6732 == null)
            {
               _SafeStr_6732 = new RoomPreviewer(_roomEngine);
               _SafeStr_6732.createRoomForPreviews();
            }
         }
      }
      
      private function isNewItemsNotificationEnabled() : Boolean
      {
         return getBoolean("toolbar.new_additions.notification.enabled");
      }
      
      public function openCatalog() : void
      {
         cancelFurniInMover();
         toggleCatalog("NORMAL",true);
      }
      
      public function openCatalogPage(param1:String, param2:String = null) : void
      {
         cancelFurniInMover();
         toggleCatalog(param2 == null ? "NORMAL" : param2,true,false);
         if(!_SafeStr_2186 || _catalogNavigators == null || !currentCatalogNavigator.initialized)
         {
            _SafeStr_7014.requestByName = param1;
            return;
         }
         currentCatalogNavigator.openPage(param1);
      }
      
      public function openRoomAdCatalogPageInExtendedMode(param1:String, param2:String, param3:String, param4:String, param5:Date, param6:int) : void
      {
         var _loc8_:int = _SafeStr_9114;
         _SafeStr_6856 = new RoomAdPurchaseData();
         _SafeStr_6856.name = param2;
         _SafeStr_6856.extended = true;
         _SafeStr_6856.extendedFlatId = _roomEngine.activeRoomId;
         _SafeStr_6856.description = param3;
         _SafeStr_6856.flatId = _roomEngine.activeRoomId;
         _SafeStr_6856.roomName = param4;
         _SafeStr_6856.expirationTime = param5;
         _SafeStr_6856.categoryId = param6;
         openCatalogPage(param1);
         var _loc7_:_SafeCls_6031 = currentCatalogNavigator.getNodeByName(param1);
         if(_loc7_ != null && _loc7_.pageId == _loc8_)
         {
            getRoomAdsPurchaseInfo();
         }
      }
      
      public function openCatalogPageByOfferId(param1:int, param2:String) : void
      {
         openCatalogPageById(-12345678,param1,param2);
      }
      
      public function openCatalogPageById(param1:int, param2:int, param3:String) : void
      {
         if(_SafeStr_2186 && _catalogNavigators != null && getCatalogNavigator(param3).initialized)
         {
            toggleCatalog(param3,true,false);
            _SafeStr_6611.setForceRefresh();
            currentCatalogNavigator.openPageById(param1,param2);
         }
         else
         {
            toggleCatalog(param3);
            _SafeStr_7014.requestById = param1;
            _SafeStr_7014.requestedOfferId = param2;
         }
      }
      
      public function openInventoryCategory(param1:String) : void
      {
         if(_inventory == null)
         {
            return;
         }
         _inventory.toggleInventoryPage(param1);
      }
      
      public function openCreditsHabblet() : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(getProperty("web.shop.relativeUrl"));
      }
      
      public function setupInventoryForRecycler(param1:Boolean) : void
      {
         if(_inventory == null)
         {
            return;
         }
         _inventory.setupRecycler(param1);
      }
      
      public function get privateRoomSessionActive() : Boolean
      {
         return _SafeStr_9037;
      }
      
      public function get tradingActive() : Boolean
      {
         if(_inventory == null)
         {
            return false;
         }
         return _inventory.tradingActive;
      }
      
      public function requestInventoryFurniToRecycler() : int
      {
         if(_inventory == null)
         {
            return 0;
         }
         return _inventory.requestSelectedFurniToRecycler();
      }
      
      public function returnInventoryFurniFromRecycler(param1:int) : Boolean
      {
         if(_inventory == null)
         {
            return false;
         }
         return _inventory.returnInventoryFurniFromRecycler(param1);
      }
      
      public function getProductData(param1:String) : _SafeCls_6043
      {
         return _sessionDataManager.getProductData(param1);
      }
      
      public function getFurnitureData(param1:int, param2:String) : _SafeCls_5982
      {
         if(param2 == "s")
         {
            var _loc3_:_SafeCls_5982 = _sessionDataManager.getFloorItemData(param1);
         }
         if(param2 == "i")
         {
            _loc3_ = _sessionDataManager.getWallItemData(param1);
         }
         return null;
      }
      
      public function getFurnitureDataByName(param1:String, param2:String, param3:int = 0) : _SafeCls_5982
      {
         if(_sessionDataManager == null)
         {
            return null;
         }
         if(param2 == "s")
         {
            var _loc4_:_SafeCls_5982 = _sessionDataManager.getFloorItemDataByName(param1);
         }
         if(param2 == "i")
         {
            _loc4_ = _sessionDataManager.getWallItemDataByName(param1);
         }
         return null;
      }
      
      public function getPurse() : _SafeCls_5994
      {
         return _SafeStr_6641;
      }
      
      public function getEarnings() : _SafeCls_5999
      {
         return _SafeStr_9274;
      }
      
      public function getRecycler() : IRecycler
      {
         return _SafeStr_6670;
      }
      
      public function getMarketPlace() : IMarketPlace
      {
         return _SafeStr_6731;
      }
      
      public function getClubGiftController() : ClubGiftController
      {
         return _SafeStr_8398;
      }
      
      public function getClubBuyController() : ClubBuyController
      {
         return _SafeStr_7268;
      }
      
      public function getClubExtendController() : ClubExtendController
      {
         return _SafeStr_7446;
      }
      
      public function getPublicMarketPlaceOffers(param1:int, param2:int, param3:String, param4:int) : void
      {
         send(new _SafeCls_169(param1,param2,param3,param4));
      }
      
      public function getRoomAdsPurchaseInfo() : void
      {
         send(new _SafeCls_542());
      }
      
      public function sendRoomAdPurchaseInitiatedEvent() : void
      {
         send(new _SafeCls_994());
      }
      
      public function getOwnMarketPlaceOffers() : void
      {
         send(new _SafeCls_555());
      }
      
      public function buyMarketPlaceOffer(param1:int) : void
      {
         send(new _SafeCls_995(param1));
      }
      
      public function redeemSoldMarketPlaceOffers() : void
      {
         send(new _SafeCls_1221());
      }
      
      public function redeemExpiredMarketPlaceOffer(param1:int) : void
      {
         send(new _SafeCls_508(param1));
      }
      
      public function getMarketplaceItemStats(param1:int, param2:int) : void
      {
         if(!_communication)
         {
            return;
         }
         send(new _SafeCls_550(param1,param2));
      }
      
      public function getGroupMembershipsController() : GuildMembershipsController
      {
         return _SafeStr_7144;
      }
      
      public function getPixelEffectIcon(param1:int) : BitmapData
      {
         var _loc2_:BitmapDataAsset = (_inventory as _SafeCls_54).assets.getAssetByName("fx_icon_" + param1 + "_png") as BitmapDataAsset;
         if(_loc2_ != null && _loc2_.content != null)
         {
            return (_loc2_.content as BitmapData).clone();
         }
         return new BitmapData(1,1,true,16777215);
      }
      
      public function getSubscriptionProductIcon(param1:int) : BitmapData
      {
         var _loc2_:BitmapDataAsset = assets.getAssetByName("icon_hc") as BitmapDataAsset;
         if(_loc2_ != null)
         {
            return (_loc2_.content as BitmapData).clone();
         }
         return new BitmapData(1,1,true,16777215);
      }
      
      public function getMintTokenProductIcon() : BitmapData
      {
         var _loc1_:BitmapDataAsset = assets.getAssetByName("minting_token_large") as BitmapDataAsset;
         if(_loc1_ != null)
         {
            return (_loc1_.content as BitmapData).clone();
         }
         return new BitmapData(1,1,true,16777215);
      }
      
      public function getSellablePetPalettes(param1:String) : Array
      {
         var _loc2_:Array = _SafeStr_7564.getValue(param1);
         if(_loc2_ != null)
         {
            return _loc2_.slice();
         }
         send(new _SafeCls_609(param1));
         return null;
      }
      
      private function updatePurse() : void
      {
         var _loc4_:String = null;
         if(_SafeStr_6560 == null)
         {
            return;
         }
         _localization.registerParameter("catalog.purse.creditbalance","balance",String(_SafeStr_6641.credits));
         _localization.registerParameter("catalog.purse.pixelbalance","balance",String(_SafeStr_6641.getActivityPointsForType(0)));
         var _loc3_:uint = 11;
         if(!_SafeStr_6641.hasClubLeft)
         {
            _loc4_ = "catalog.purse.club.join";
         }
         else
         {
            if(_SafeStr_6641.isVIP)
            {
               _loc4_ = "catalog.purse.vipdays";
               _loc3_ = 12;
            }
            else
            {
               _loc4_ = "catalog.purse.clubdays";
            }
            _localization.registerParameter(_loc4_,"days",String(_SafeStr_6641.clubDays));
            _localization.registerParameter(_loc4_,"months",String(_SafeStr_6641.clubPeriods));
         }
         var _loc2_:IIconWindow = _SafeStr_6560.findChildByName("clubIcon") as IIconWindow;
         if(_loc2_)
         {
            _loc2_.style = _loc3_;
         }
         var _loc1_:ITextWindow = _SafeStr_6560.findChildByName("clubText") as ITextWindow;
         if(_loc1_)
         {
            _loc1_.caption = _localization.getLocalization(_loc4_);
         }
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type != "HTE_TOOLBAR_CLICK")
         {
            return;
         }
         switch(param1.iconId)
         {
            case "HTIE_ICON_CATALOGUE":
               toggleCatalog("NORMAL");
               break;
            case "HTIE_ICON_BUILDER":
               toggleCatalog("BUILDERS_CLUB");
         }
      }
      
      private function setElementColour(param1:String, param2:int) : void
      {
         if(_SafeStr_6560 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _SafeStr_6560.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.color = param2;
         }
      }
      
      public function get buildersClubEnabled() : Boolean
      {
         return getBoolean("builders.club.enabled");
      }
      
      public function toggleCatalog(param1:String, param2:Boolean = false, param3:Boolean = true) : void
      {
         if(!_sessionDataManager.hasSecurity(5) && !buildersClubEnabled)
         {
            param1 = "NORMAL";
         }
         var _loc5_:* = param1 != _SafeStr_2773;
         _SafeStr_2773 = param1;
         cancelFurniInMover();
         if(_SafeStr_6560 == null)
         {
            if(init() == false)
            {
               return;
            }
         }
         if(currentCatalogNavigator == null || !currentCatalogNavigator.initialized)
         {
            refreshCatalogIndex(_SafeStr_2773);
         }
         if(!mainWindowVisible() || param2 || _loc5_)
         {
            if(_SafeStr_2974)
            {
               _SafeStr_2974 = false;
               events.dispatchEvent(new CatalogEvent("CATALOG_NEW_ITEMS_HIDE"));
               markNewAdditionPageOpened();
            }
            showMainWindow();
         }
         else if(!WindowToggle.isHiddenByOtherWindows(_SafeStr_6560))
         {
            hideMainWindow();
         }
         if(mainWindowVisible())
         {
            if(_SafeStr_6560 != null)
            {
               _SafeStr_6560.activate();
               var _loc4_:ITextFieldWindow = _SafeStr_6560.findChildByName("search.input") as ITextFieldWindow;
               if(_loc4_)
               {
                  null.focus();
                  null.setSelection(0,null.text.length);
               }
            }
            else
            {
               _SafeCls_48.log("[Catalog] No main container!");
            }
            HabboTracking.getInstance().trackGoogle("catalogue","open");
         }
         if(_SafeStr_6560 != null)
         {
            _SafeStr_6560.color = param1 == "NORMAL" ? 4296112 : 16758076;
            _SafeStr_6560.caption = param1 == "NORMAL" ? "${catalog.title}" : "${builder.catalog.title}";
            _SafeStr_6560.findChildByName("catalog.header.background.border").color = param1 == "NORMAL" ? 4281819765 : 4283320388;
            _SafeStr_6560.findChildByName("catalog.header.background.body").color = param1 == "NORMAL" ? 4279123794 : 4281149220;
            _SafeStr_6560.findChildByName("catalog.mode.header").visible = param1 == "NORMAL";
            _SafeStr_6560.findChildByName("builder.mode.header").visible = param1 == "BUILDERS_CLUB";
            refreshBuilderStatus();
         }
         if(mainWindowVisible())
         {
            events.dispatchEvent(new Event("HABBO_CATALOG_TRACKING_EVENT_OPEN"));
            if(_SafeStr_6670 != null && getCurrentLayoutCode() == "recycler")
            {
               _SafeStr_6670.activate();
            }
         }
         else
         {
            events.dispatchEvent(new Event("HABBO_CATALOG_TRACKING_EVENT_CLOSE"));
            if(_SafeStr_6670 != null && getCurrentLayoutCode() == "recycler")
            {
               _SafeStr_6670.cancel();
            }
         }
         if(_SafeStr_6670 != null)
         {
            setupInventoryForRecycler(_SafeStr_6670.active && mainWindowVisible());
         }
         if(_loc5_ && currentCatalogNavigator != null)
         {
            if(param3)
            {
               currentCatalogNavigator.deactivateCurrentNode();
               currentCatalogNavigator.loadFrontPage();
            }
            currentCatalogNavigator.showIndex();
            if(_SafeStr_6611 != null)
            {
               _SafeStr_6611.setForceRefresh();
            }
         }
      }
      
      private function getCurrentLayoutCode() : String
      {
         if(_SafeStr_6611 == null)
         {
            return "";
         }
         return _SafeStr_6611.getCurrentLayoutCode();
      }
      
      private function refreshCatalogIndex(param1:String) : void
      {
         send(new _SafeCls_687(param1));
      }
      
      private function markNewAdditionPageOpened() : void
      {
         send(new _SafeCls_1076());
      }
      
      private function createCatalogNavigators() : void
      {
         _catalogNavigators = new Dictionary();
         _catalogNavigators["NORMAL"] = new CatalogNavigator(this,_SafeStr_6560,"NORMAL");
         _catalogNavigators["BUILDERS_CLUB"] = new CatalogNavigator(this,_SafeStr_6560,"BUILDERS_CLUB");
         var _loc1_:BitmapDataAsset = assets.getAssetByName("purse_coins_small") as BitmapDataAsset;
         setElementImage("creditsIcon",_loc1_.content as BitmapData);
         var _loc3_:BitmapDataAsset = assets.getAssetByName("purse_pixels_small") as BitmapDataAsset;
         setElementImage("pixelsIcon",_loc3_.content as BitmapData);
         var _loc2_:BitmapDataAsset = assets.getAssetByName("purse_club_small") as BitmapDataAsset;
         setElementImage("clubIcon",_loc2_.content as BitmapData);
      }
      
      private function createCatalogViewer() : void
      {
         var _loc1_:_SafeCls_5986 = _SafeStr_6560.findChildByName("layoutContainer") as _SafeCls_5986;
         _SafeStr_6611 = new CatalogViewer(this,_loc1_);
      }
      
      private function createMainWindow() : void
      {
         var _loc4_:String = null;
         if(useNonTabbedCatalog())
         {
            _loc4_ = "catalog_ubuntu";
         }
         else
         {
            _loc4_ = "catalog_ubuntu_with_tabs";
         }
         var _loc5_:XmlAsset = assets.getAssetByName(_loc4_) as XmlAsset;
         _SafeStr_6560 = _windowManager.buildFromXML(_loc5_.content as XML,1) as _SafeCls_5986;
         _SafeStr_6560.tags.push("habbo_catalog");
         _SafeStr_6560.position = DEFAULT_VIEW_LOCATION_LARGE;
         hideMainWindow();
         var _loc3_:_SafeCls_5959 = _SafeStr_6560.findChildByName("titlebar_close_button");
         if(_loc3_ == null)
         {
            _loc3_ = _SafeStr_6560.findChildByTag("close");
         }
         if(_loc3_ != null)
         {
            _loc3_.procedure = onWindowClose;
         }
         var _loc1_:ITextFieldWindow = _SafeStr_6560.findChildByName("search.input") as ITextFieldWindow;
         if(_loc1_)
         {
            _loc1_.addEventListener("WKE_KEY_DOWN",onSearchInputEvent);
            _loc1_.addEventListener("WKE_KEY_UP",onSearchInputEvent);
            _loc1_.setSelection(0,_loc1_.text.length);
            _loc1_.focus();
            var _loc2_:_SafeCls_5959 = _SafeStr_6560.findChildByName("clear_search_button");
         }
      }
      
      public function set isBusy(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         if(_SafeStr_6560)
         {
            _SafeStr_6560.caption = param1 ? "${generic.loading}" : "${catalog.title}";
            _loc2_ = _SafeStr_6560.findChildByName("search_waiting_for_results_mask");
            if(_loc2_)
            {
               _loc2_.visible = param1;
            }
         }
      }
      
      private function onSelectSearch(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextFieldWindow = param1.target as ITextFieldWindow;
         if(_loc2_)
         {
            _loc2_.setSelection(0,_loc2_.text.length);
            _loc2_.focus();
         }
      }
      
      private function onClearSearch(param1:WindowMouseEvent = null) : void
      {
         var _loc2_:ITextFieldWindow = _SafeStr_6560.findChildByName("search.input") as ITextFieldWindow;
         _loc2_.caption = "";
         _loc2_.setSelection(0,_loc2_.text.length);
         _loc2_.focus();
         var _loc3_:IStaticBitmapWrapperWindow = _SafeStr_6560.findChildByName("search.clear.icon") as IStaticBitmapWrapperWindow;
         _loc3_.assetUri = "common_small_pen";
         if(_SafeStr_6611.previousPageId > 0)
         {
            currentCatalogNavigator.openPageById(_SafeStr_6611.previousPageId,-1);
         }
         _SafeStr_6560.findChildByName("search.helper").visible = true;
      }
      
      private function onSearchInputEvent(param1:WindowKeyboardEvent) : void
      {
         if(param1.type == "WKE_KEY_DOWN")
         {
            if(_SafeStr_7710)
            {
               _SafeStr_7710.stop();
            }
            return;
         }
         if(_SafeStr_7710 == null)
         {
            _SafeStr_7710 = new Timer(50,1);
         }
         if(param1.target.caption.length >= 3)
         {
            _SafeStr_7710.addEventListener("timer",onKeyUpSearchTimer);
            _SafeStr_7710.start();
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6560.findChildByName("search.helper");
         _loc2_.visible = param1.target.caption.length == 0;
         var _loc3_:IStaticBitmapWrapperWindow = _SafeStr_6560.findChildByName("search.clear.icon") as IStaticBitmapWrapperWindow;
         _loc3_.assetUri = param1.target.caption.length > 0 ? "icons_close" : "common_small_pen";
         if(param1.target.caption.length == 0)
         {
            onClearSearch();
         }
         else if(param1.keyCode == 13)
         {
            performSearch(param1.target.caption);
         }
      }
      
      private function onKeyUpSearchTimer(param1:TimerEvent) : void
      {
         var _loc2_:ITextFieldWindow = _SafeStr_6560.findChildByName("search.input") as ITextFieldWindow;
         performSearch(_loc2_.caption);
      }
      
      private function performSearch(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc8_:* = undefined;
         var _loc5_:* = undefined;
         if(_SafeStr_7710)
         {
            _SafeStr_7710.stop();
         }
         if(_SafeStr_6987 == null || param1 == null || param1.length == 0)
         {
            return;
         }
         var _loc2_:Array = [];
         var _loc4_:Vector.<_SafeCls_5982> = new Vector.<_SafeCls_5982>(0);
         var _loc7_:String = param1.toLocaleLowerCase().replace(" ","");
         for each(var _loc6_ in _SafeStr_6987)
         {
            if(!(_SafeStr_2773 == "BUILDERS_CLUB" && !_loc6_.availableForBuildersClub))
            {
               if(!(_SafeStr_2773 == "NORMAL" && _loc6_.excludedFromDynamic))
               {
                  _loc3_ = [_loc6_.localizedName,_loc6_.description,_loc6_.className].join(" ");
                  _loc3_ = _loc3_.replace(/ /gi,"");
                  if(_SafeStr_2773 == "BUILDERS_CLUB" && _loc6_.purchaseOfferId == -1 && _loc6_.rentOfferId == -1)
                  {
                     if(_loc6_.furniLine != "" && _loc2_.indexOf(_loc6_.furniLine) < 0)
                     {
                        if(_loc3_.toLocaleLowerCase().indexOf(_loc7_) >= 0)
                        {
                           _loc2_.push(_loc6_.furniLine);
                        }
                     }
                  }
                  else
                  {
                     _loc8_ = currentCatalogNavigator.getNodesByOfferId(_loc6_.purchaseOfferId,true);
                     _loc5_ = currentCatalogNavigator.getNodesByOfferId(_loc6_.rentOfferId,true);
                     if(_loc8_ != null || _SafeStr_2773 == "NORMAL" && _loc5_ != null)
                     {
                        if(_loc3_.toLocaleLowerCase().indexOf(_loc7_) >= 0)
                        {
                           _loc4_.push(_loc6_);
                           if(_loc4_.length >= 200)
                           {
                              break;
                           }
                        }
                     }
                  }
               }
            }
         }
         localization.registerParameter("catalog.search.results","count",_loc4_.length.toString());
         localization.registerParameter("catalog.search.results","needle",param1);
         _SafeStr_6560.findChildByName("catalog.header.title").caption = "${catalog.search.header}";
         currentCatalogNavigator.deactivateCurrentNode();
         _SafeStr_6611.showSearchResults(_loc4_);
         currentCatalogNavigator.filter(_loc7_,_loc2_);
      }
      
      public function furniDataReady() : void
      {
         _SafeStr_6987 = _sessionDataManager.getFurniData(this);
         _SafeStr_9299 = null;
      }
      
      private function onRoomSessionEvent(param1:RoomSessionEvent) : void
      {
         switch(param1.type)
         {
            case "RSE_STARTED":
               _SafeStr_9037 = param1.session.isPrivateRoom;
               _SafeStr_7276 = param1.session;
               if(_SafeStr_6670 != null)
               {
                  _SafeStr_6670.setRoomSessionActive(true);
               }
               break;
            case "RSE_ENDED":
               _SafeStr_9037 = false;
               _SafeStr_7276 = null;
               if(_SafeStr_6670 != null)
               {
                  _SafeStr_6670.setRoomSessionActive(false);
               }
         }
         if(currentPage != null)
         {
            currentPage.dispatchWidgetEvent(new CatalogWidgetRoomChangedEvent());
         }
      }
      
      private function createRecycler() : void
      {
         _SafeStr_6670 = new RecyclerLogic(this,_windowManager);
      }
      
      private function createMarketPlace() : void
      {
         if(_SafeStr_6731 == null)
         {
            _SafeStr_6731 = new MarketPlaceLogic(this,_windowManager,_roomEngine);
         }
      }
      
      private function createClubGiftController() : void
      {
         if(_SafeStr_8398 == null)
         {
            _SafeStr_8398 = new ClubGiftController(this);
         }
      }
      
      private function createClubBuyController() : void
      {
         if(_SafeStr_7268 == null)
         {
            _SafeStr_7268 = new ClubBuyController(this,connection);
         }
      }
      
      private function createClubExtendController() : void
      {
         if(_SafeStr_7446 == null)
         {
            _SafeStr_7446 = new ClubExtendController(this);
         }
      }
      
      private function createGroupMembershipsController() : void
      {
         if(_SafeStr_7144 == null)
         {
            _SafeStr_7144 = new GuildMembershipsController(this);
         }
      }
      
      private function getGiftWrappingConfiguration() : void
      {
         send(new _SafeCls_1082());
      }
      
      public function getHabboClubOffers(param1:int) : void
      {
         send(new _SafeCls_1316(param1));
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideMainWindow();
         if(_SafeStr_6611 != null)
         {
            _SafeStr_6611.catalogWindowClosed();
         }
         if(_SafeStr_6670 != null && getCurrentLayoutCode() == "recycler")
         {
            _SafeStr_6670.cancel();
            setupInventoryForRecycler(false);
         }
      }
      
      private function onCatalogIndex(param1:_SafeCls_377) : void
      {
         var _loc2_:_SafeCls_5957 = getCatalogNavigator(param1.catalogType);
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_2974 = param1.newAdditionsAvailable;
         _loc2_.buildCatalogIndex(param1.root);
         if(param1.catalogType == _SafeStr_2773)
         {
            _loc2_.showIndex();
         }
         switch(_SafeStr_7014.requestType)
         {
            case 0:
               if(_SafeStr_2974 && _SafeStr_9620 && !newAdditionsPageOpenDisabled && param1.catalogType == "NORMAL")
               {
                  events.dispatchEvent(new CatalogEvent("CATALOG_NEW_ITEMS_SHOW"));
                  openCatalogPage("new_additions");
                  break;
               }
               _loc2_.loadFrontPage();
               break;
            case 1:
               _loc2_.openPageById(_SafeStr_7014.requestId,_SafeStr_7014.requestedOfferId);
               _SafeStr_7014.resetRequest();
               break;
            case 2:
               _loc2_.openPage(_SafeStr_7014.requestName);
               _SafeStr_7014.resetRequest();
         }
      }
      
      private function onCatalogPage(param1:_SafeCls_1249) : void
      {
         var _loc10_:* = undefined;
         var _loc11_:_SafeCls_6043 = null;
         var _loc8_:_SafeCls_5982 = null;
         var _loc12_:Offer = null;
         var _loc13_:_SafeCls_1580 = param1.getParser();
         if(_loc13_.catalogType != _SafeStr_2773)
         {
            return;
         }
         var _loc9_:int = _loc13_.pageId;
         var _loc4_:String = _loc13_.layoutCode;
         var _loc5_:Array = _loc13_.localization.images.concat();
         var _loc14_:Array = _loc13_.localization.texts.concat();
         var _loc2_:_SafeCls_6060 = new PageLocalization(_loc5_,_loc14_);
         var _loc15_:int = _loc13_.offerId;
         var _loc6_:Boolean = _loc13_.acceptSeasonCurrencyAsCredits;
         var _loc3_:Vector.<_SafeCls_5979> = new Vector.<_SafeCls_5979>(0);
         for each(var _loc16_ in _loc13_.offers)
         {
            _loc10_ = new Vector.<_SafeCls_6006>(0);
            _loc11_ = getProductData(_loc16_.localizationId);
            for each(var _loc7_ in _loc16_.products)
            {
               _loc8_ = getFurnitureData(_loc7_.furniClassId,_loc7_.productType);
               _loc10_.push(new Product(_loc7_.productType,_loc7_.furniClassId,_loc7_.extraParam,_loc7_.productCount,_loc11_,_loc8_,this,_loc7_.uniqueLimitedItem,_loc7_.uniqueLimitedItemSeriesSize,_loc7_.uniqueLimitedItemsLeft));
            }
            if(!(_loc10_.length == 0 && !HabboCatalogUtils.buildersClub(_loc16_.localizationId)))
            {
               _loc12_ = new Offer(_loc16_.offerId,_loc16_.localizationId,_loc16_.isRent,_loc16_.priceInCredits,_loc16_.priceInActivityPoints,_loc16_.activityPointType,_loc16_.priceInSilver,_loc16_.giftable,_loc16_.clubLevel,_loc10_,_loc16_.bundlePurchaseAllowed,this);
               if(_loc12_.productContainer != null && isOfferCompatibleWithCurrentMode(_loc12_))
               {
                  _loc3_.push(_loc12_);
               }
               else
               {
                  _loc12_.dispose();
               }
            }
         }
         if(_loc13_.frontPageItems != null && _loc13_.frontPageItems.length > 0)
         {
            _frontPageItems = _loc13_.frontPageItems;
         }
         if(_SafeStr_6611 != null && _SafeStr_9114 == _loc9_)
         {
            _SafeStr_6611.showCatalogPage(_loc9_,_loc4_,_loc2_,_loc3_,_loc15_,_loc6_);
         }
         isBusy = false;
      }
      
      private function isOfferCompatibleWithCurrentMode(param1:Offer) : Boolean
      {
         return _SafeStr_2773 == "NORMAL" || param1.pricingModel != "pricing_model_bundle" && param1.pricingModel != "pricing_model_multi";
      }
      
      private function onCatalogPublished(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_982 = param1 as _SafeCls_982;
         if(_loc2_.newFurniDataHash)
         {
            sessionDataManager.newFurniDataHash = _loc2_.newFurniDataHash;
         }
         _SafeStr_9006 = true;
         var _loc3_:Boolean = mainWindowVisible();
         reset();
         if(_loc3_)
         {
            _windowManager.alert("${catalog.alert.published.title}","${catalog.alert.published.description}",0,alertDialogEventProcessor);
         }
         else if(_notifications)
         {
            var _loc4_:String = localization.getLocalization("catalog.alert.published.description");
            _notifications.addItem(null,"info","if_icon_temp_png");
         }
      }
      
      private function refreshFurniData() : void
      {
         sessionDataManager.refreshFurniData();
         _SafeStr_9006 = false;
      }
      
      private function onNftStorePurchase(param1:_SafeCls_803) : void
      {
         var _loc4_:_SafeCls_6025 = null;
         var _loc3_:String = null;
         var _loc2_:_SafeCls_1411 = param1.getParser();
         if(_loc2_.result == _SafeCls_1411._SafeStr_3844)
         {
            _windowManager.alert("${catalog.alert.purchaseerror.title}","${notification.nft.purchase.error}",0,null);
         }
         else
         {
            _loc4_ = _SafeStr_6584.getNftImage();
            _loc3_ = _SafeStr_6677.getProductName(_loc4_.productInfo);
            _notifications.addItem(_localization.getLocalizationWithParams("notifications.text.purchase.ok","","productName",_loc3_),"info","icon_curator_stamp_large_png");
         }
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      private function onPurchaseError(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_298 = param1 as _SafeCls_298;
         var _loc2_:_SafeCls_1577 = _loc3_.getParser();
         var _loc4_:int = _loc2_.errorCode;
         var _loc5_:String = _loc4_ > 0 ? "${catalog.alert.purchaseerror.description." + _loc4_ + "}" : "${catalog.alert.purchaseerror.description}";
         _windowManager.alert("${catalog.alert.purchaseerror.title}",_loc5_,0,alertDialogEventProcessor);
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      private function onPurchaseNotAllowed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1064 = param1 as _SafeCls_1064;
         var _loc3_:_SafeCls_1554 = _loc2_.getParser();
         var _loc4_:int = _loc3_.errorCode;
         var _loc5_:String = "";
         switch(_loc4_ - 1)
         {
            case 0:
               _loc5_ = "${catalog.alert.purchasenotallowed.hc.description}";
               break;
            default:
               _loc5_ = "${catalog.alert.purchasenotallowed.unknown.description}";
         }
         _windowManager.alert("${catalog.alert.purchasenotallowed.title}",_loc5_,0,alertDialogEventProcessor);
      }
      
      private function onPurchaseOK(param1:IMessageEvent) : void
      {
         var _loc6_:_SafeCls_6139 = null;
         var _loc2_:BitmapData = null;
         var _loc7_:Point = null;
         var _loc5_:String = null;
         var _loc3_:_SafeCls_1178 = param1 as _SafeCls_1178;
         var _loc4_:_SafeCls_1667 = _loc3_.getParser();
         events.dispatchEvent(new CatalogFurniPurchaseEvent(_loc4_.offer.localizationId));
         if(_SafeStr_6584 != null)
         {
            if(!_SafeStr_6991 && !_SafeStr_6584.isGiftPurchase())
            {
               _loc6_ = _SafeStr_6584.getIconWrapper();
               if(_loc6_)
               {
                  _loc2_ = _loc6_.bitmap;
                  if(_loc2_)
                  {
                     _loc7_ = new Point();
                     _loc6_.getGlobalPosition(_loc7_);
                     _loc5_ = "HTIE_ICON_INVENTORY";
                     if(_SafeStr_6584.productType == "e")
                     {
                        _loc5_ = "HTIE_ICON_MEMENU";
                     }
                     _toolbar.createTransitionToIcon(_loc5_,_loc2_.clone(),_loc7_.x,_loc7_.y);
                  }
               }
            }
            _SafeStr_6584.ltdRaffleEnded();
            _SafeStr_6584.dispose();
         }
         _SafeStr_6584 = null;
      }
      
      private function onGiftReceiverNotFound(param1:_SafeCls_924) : void
      {
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.receiverNotFound();
         }
      }
      
      private function onNotEnoughBalance(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_853 = param1 as _SafeCls_853;
         var _loc2_:_SafeCls_1355 = _loc3_.getParser();
         if(_loc2_.notEnoughCredits)
         {
            showNotEnoughCreditsAlert();
         }
         else if(_loc2_.notEnoughActivityPoints)
         {
            showNotEnoughActivityPointsAlert(_loc2_.activityPointType);
         }
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.notEnoughCredits();
         }
      }
      
      public function setLeftPaneVisibility(param1:Boolean) : void
      {
         if(!_SafeStr_6560)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6560.findChildByName("navigationContainer");
         if(_loc2_)
         {
            _loc2_.visible = param1;
         }
         _loc2_ = _SafeStr_6560.findChildByName("searchContainer");
         if(_loc2_)
         {
            _loc2_.visible = param1;
         }
      }
      
      public function showNotEnoughCreditsAlert() : void
      {
         if(!_windowManager)
         {
            return;
         }
         _windowManager.confirm("${catalog.alert.notenough.title}","${catalog.alert.notenough.credits.description}",0,noCreditsConfirmDialogEventProcessor);
      }
      
      public function showNotEnoughActivityPointsAlert(param1:int) : void
      {
         var _loc2_:String = getActivityPointName(param1);
         var _loc3_:String = localization.getLocalizationWithParams("catalog.alert.notenough.activitypoints.title","","currencyname",_loc2_);
         var _loc4_:String = localization.getLocalizationWithParams("catalog.alert.notenough.activitypoints.description","","currencyname",_loc2_);
         if(param1 == 0)
         {
            _windowManager.confirm(_loc3_,_loc4_,0,noDucketsConfirmDialogEventProcessor);
         }
         else
         {
            _windowManager.alert(_loc3_,_loc4_,0,alertDialogEventProcessor);
         }
      }
      
      public function getActivityPointName(param1:int) : String
      {
         var _loc2_:String = getProperty("activitypoint.name." + param1);
         return localization.getLocalization(_loc2_,_loc2_);
      }
      
      private function onSilverBalance(param1:_SafeCls_1131) : void
      {
         var _loc2_:_SafeCls_1831 = param1.getParser();
         _SafeStr_6641.silverBalance = _loc2_.silverBalance;
         events.dispatchEvent(new PurseEvent("catalog_purse_silver_balance",_SafeStr_6641.silverBalance,0));
         events.dispatchEvent(new PurseUpdateEvent());
      }
      
      private function onEmeraldBalance(param1:_SafeCls_402) : void
      {
         var _loc2_:_SafeCls_1812 = param1.getParser();
         _SafeStr_6641.emeraldBalance = _loc2_.emeraldBalance;
         events.dispatchEvent(new PurseEvent("catalog_purse_emerald_balance",_SafeStr_6641.emeraldBalance,0));
         events.dispatchEvent(new PurseUpdateEvent());
      }
      
      private function onVoucherRedeemOk(param1:_SafeCls_346) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:String = "${catalog.alert.voucherredeem.ok.description}";
         if(param1.productName != "")
         {
            _loc2_ = "catalog.alert.voucherredeem.ok.description.furni";
            _localization.registerParameter(_loc2_,"productName",param1.productName);
            _localization.registerParameter(_loc2_,"productDescription",param1.productDescription);
            _loc2_ = "${" + _loc2_ + "}";
         }
         _windowManager.alert("${catalog.alert.voucherredeem.ok.title}",_loc2_,0,alertDialogEventProcessor);
      }
      
      private function onVoucherRedeemError(param1:_SafeCls_868) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:String = "${catalog.alert.voucherredeem.error.description." + param1.errorCode + "}";
         _windowManager.alert("${catalog.alert.voucherredeem.error.title}",_loc3_,0,alertDialogEventProcessor);
      }
      
      private function onApproveNameResult(param1:_SafeCls_724) : void
      {
         if(param1 == null || _SafeStr_6611 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1616 = param1.getParser();
         _SafeStr_6611.dispatchWidgetEvent(new CatalogWidgetApproveNameResultEvent(_loc2_.result,_loc2_.nameValidationInfo));
      }
      
      private function onCreditBalance(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_615 = param1 as _SafeCls_615;
         var _loc2_:_SafeCls_1453 = _loc3_.getParser();
         _SafeStr_6641.credits = _loc2_.balance;
         updatePurse();
         if(!_SafeStr_9792 && _soundManager != null)
         {
            _soundManager.playSound("HBST_purchase");
         }
         _SafeStr_9792 = false;
         events.dispatchEvent(new PurseEvent("catalog_purse_credit_balance",_SafeStr_6641.credits,0));
         events.dispatchEvent(new PurseUpdateEvent());
      }
      
      private function onActivityPointNotification(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_627 = param1 as _SafeCls_627;
         _SafeStr_6641.activityPoints[_loc2_.type] = _loc2_.amount;
         updatePurse();
         if(_soundManager != null && _loc2_.type == 0)
         {
            _soundManager.playSound("HBST_pixels");
         }
         events.dispatchEvent(new PurseEvent("catalog_purse_activity_point_balance",_loc2_.amount,_loc2_.type));
         events.dispatchEvent(new PurseUpdateEvent());
      }
      
      private function onActivityPoints(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_408 = param1 as _SafeCls_408;
         _SafeStr_6641.activityPoints = _loc3_.points;
         updatePurse();
         for(var _loc2_ in _loc3_.points)
         {
            _loc4_ = int(_loc2_);
            events.dispatchEvent(new PurseEvent("catalog_purse_activity_point_balance",_loc3_.points[_loc4_],_loc4_));
         }
         events.dispatchEvent(new PurseUpdateEvent());
      }
      
      private function onSubscriptionInfo(param1:IMessageEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:_SafeCls_1651 = (param1 as _SafeCls_1269).getParser();
         _SafeStr_6641.clubDays = Math.max(0,_loc2_.daysToPeriodEnd);
         _SafeStr_6641.clubPeriods = Math.max(0,_loc2_.periodsSubscribedAhead);
         _SafeStr_6641.isVIP = _loc2_.isVIP;
         _SafeStr_6641.pastClubDays = _loc2_.pastClubDays;
         _SafeStr_6641.pastVipDays = _loc2_.pastVipDays;
         _SafeStr_6641.isExpiring = _loc2_.responseType == 3 ? true : false;
         _SafeStr_6641.minutesUntilExpiration = _loc2_.minutesUntilExpiration;
         _SafeStr_6641.minutesSinceLastModified = _loc2_.minutesSinceLastModified;
         if(ExternalInterface.available)
         {
            if(_loc2_.productName == "habbo_club" || _loc2_.productName == "club_habbo")
            {
               _loc3_ = _loc2_.isVIP && _loc2_.minutesUntilExpiration > 0;
               ExternalInterface.call("FlashExternalInterface.subscriptionUpdated",_loc3_);
            }
         }
         updatePurse();
         if(_loc2_.responseType == 2)
         {
            reset();
            if(_SafeStr_7334 != null)
            {
               openCatalogPage(_SafeStr_7334);
               _SafeStr_7334 = null;
            }
         }
      }
      
      private function onClubGiftInfo(param1:_SafeCls_1095) : void
      {
         if(!param1 || !_SafeStr_8398)
         {
            return;
         }
         var _loc2_:_SafeCls_1902 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_8398.setInfo(_loc2_.daysUntilNextGift,_loc2_.giftsAvailable,_loc2_.offers,_loc2_.giftData);
      }
      
      private function onRecyclerStatus(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1929 = (param1 as _SafeCls_1220).getParser();
         if(_loc2_ == null || _SafeStr_6670 == null)
         {
            return;
         }
         _SafeStr_6670.setSystemStatus(_loc2_.recyclerStatus,_loc2_.recyclerTimeoutSeconds);
      }
      
      private function onRecyclerFinished(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1737 = (param1 as _SafeCls_572).getParser();
         if(_loc2_ == null || _SafeStr_6670 == null)
         {
            return;
         }
         _SafeStr_6670.setFinished(_loc2_.recyclerFinishedStatus,_loc2_.prizeId);
      }
      
      private function onRecyclerPrizes(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1409 = (param1 as _SafeCls_1271).getParser();
         if(_loc2_ == null || _SafeStr_6670 == null)
         {
            return;
         }
         _SafeStr_6670.storePrizeTable(_loc2_.prizeLevels);
      }
      
      private function onMarketPlaceOffers(param1:IMessageEvent) : void
      {
         if(_SafeStr_6731 != null)
         {
            _SafeStr_6731.onOffers(param1);
         }
      }
      
      private function onMarketPlaceOwnOffers(param1:IMessageEvent) : void
      {
         if(_SafeStr_6731 != null)
         {
            _SafeStr_6731.onOwnOffers(param1);
         }
      }
      
      private function onMarketPlaceBuyResult(param1:IMessageEvent) : void
      {
         if(_SafeStr_6731 != null)
         {
            _SafeStr_6731.onBuyResult(param1);
         }
      }
      
      private function onMarketPlaceCancelResult(param1:IMessageEvent) : void
      {
         if(_SafeStr_6731 != null)
         {
            _SafeStr_6731.onCancelResult(param1);
         }
      }
      
      private function onGiftWrappingConfiguration(param1:_SafeCls_418) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_9797 = new GiftWrappingConfiguration(param1);
      }
      
      private function onMarketplaceItemStats(param1:_SafeCls_585) : void
      {
         if(!param1 || !_SafeStr_6731)
         {
            return;
         }
         var _loc2_:_SafeCls_1347 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:_SafeCls_6073 = new _SafeCls_6073();
         _loc3_.averagePrice = _loc2_.averagePrice;
         _loc3_.offerCount = _loc2_.offerCount;
         _loc3_.historyLength = _loc2_.historyLength;
         _loc3_.dayOffsets = _loc2_.dayOffsets;
         _loc3_.averagePrices = _loc2_.averagePrices;
         _loc3_.soldAmounts = _loc2_.soldAmounts;
         _loc3_.furniCategoryId = _loc2_.furniCategoryId;
         _loc3_.furniTypeId = _loc2_.furniTypeId;
         _SafeStr_6731.itemStats = _loc3_;
      }
      
      private function onMarketplaceConfiguration(param1:_SafeCls_354) : void
      {
         if(!param1 || !_SafeStr_6731)
         {
            return;
         }
         var _loc2_:_SafeCls_1750 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_6731.averagePricePeriod = _loc2_.averagePricePeriod;
      }
      
      private function onMarketplaceMakeOfferResult(param1:_SafeCls_1098) : void
      {
         if(!param1 || !_SafeStr_6731)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.result == 1)
         {
            _SafeStr_6731.refreshOffers();
         }
      }
      
      private function onHabboClubOffers(param1:_SafeCls_788) : void
      {
         var _loc2_:_SafeCls_1782 = param1.getParser();
         if(_SafeStr_7268 != null && (_loc2_.source == 0 || _loc2_.source == 1 || _loc2_.source == 2 || _loc2_.source == 6))
         {
            _SafeStr_7268.onOffers(_loc2_);
         }
      }
      
      private function onHabboClubExtendOffer(param1:_SafeCls_978) : void
      {
         if(!_SafeStr_2186)
         {
            init();
         }
         if(_SafeStr_7446)
         {
            _SafeStr_7446.onOffer(param1);
         }
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
      }
      
      private function onSellablePalettes(param1:_SafeCls_365) : void
      {
         var _loc2_:_SafeCls_1650 = param1.getParser();
         _SafeStr_7564.remove(_loc2_.productCode);
         var _loc3_:Array = _loc2_.sellablePalettes;
         if(_loc3_ != null)
         {
            _SafeStr_7564.add(_loc2_.productCode,_loc3_.slice());
            _SafeStr_6611.dispatchWidgetEvent(new CatalogWidgetSellablePetPalettesEvent(_loc2_.productCode,_loc3_.slice()));
         }
      }
      
      private function setElementImage(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_6139 = _SafeStr_6560.findChildByName(param1) as _SafeCls_6139;
         if(_loc3_ != null)
         {
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(0,0));
         }
         else
         {
            _SafeCls_48.log("Could not find element: " + param1);
         }
      }
      
      private function alertDialogEventProcessor(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         resetPlacedOfferData();
      }
      
      private function noCreditsConfirmDialogEventProcessor(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         resetPlacedOfferData();
         if(param2.type == "WE_OK")
         {
            HabboWebTools.openWebPageAndMinimizeClient(getProperty("web.shop.relativeUrl"));
         }
      }
      
      private function noDucketsConfirmDialogEventProcessor(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         var _loc3_:String = null;
         param1.dispose();
         resetPlacedOfferData();
         if(param2.type == "WE_OK")
         {
            _loc3_ = getProperty("link.format.duckets");
            if(_loc3_ != "")
            {
               _windowManager.alert("${catalog.alert.external.link.title}","${catalog.alert.external.link.desc}",0,onExternalLink);
               HabboWebTools.navigateToURL(_loc3_,"habboMain");
            }
         }
      }
      
      private function onExternalLink(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      public function redeemVoucher(param1:String) : void
      {
         var _loc2_:IMessageComposer = new _SafeCls_580(param1);
         send(_loc2_);
         _loc2_.dispose();
         _loc2_ = null;
      }
      
      public function productDataReady() : void
      {
         _SafeStr_8731 = true;
         events.dispatchEvent(new CatalogEvent("CATALOG_INITIALIZED"));
      }
      
      public function isDraggable(param1:_SafeCls_5979) : Boolean
      {
         return getBoolean("catalog.drag_and_drop") && _SafeStr_7276 != null && (_SafeStr_6611.currentPage == null || _SafeStr_6611.currentPage.allowDragging) && (_SafeStr_2773 == "NORMAL" && (_SafeStr_7276.isRoomOwner || _SafeStr_7276.isGuildRoom && _SafeStr_7276.roomControllerLevel >= 2) || _SafeStr_2773 == "BUILDERS_CLUB" && getBuilderFurniPlaceableStatusForOffer(param1) == 0) && param1.pricingModel != "pricing_model_bundle" && param1.pricingModel != "pricing_model_multi" && param1.product != null && param1.product.productType != "e" && param1.product.productType != "h";
      }
      
      public function getBuilderFurniPlaceableStatusForOffer(param1:_SafeCls_5979) : int
      {
         if(param1 == null)
         {
            return 1;
         }
         if(builderFurniCount < 0 || builderFurniCount >= builderFurniLimit)
         {
            return 2;
         }
         if(roomSession == null)
         {
            return 3;
         }
         return getBuilderFurniPlaceableStatus();
      }
      
      public function getBuilderFurniPlaceableStatus() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:IRoomObject = null;
         var _loc1_:_SafeCls_6113 = null;
         if(!roomSession.isRoomOwner && roomSession.isGuildRoom && !getBoolean("builders.club.furniture.placement.group.room.enabled"))
         {
            return 5;
         }
         if(roomSession.roomControllerLevel < 3)
         {
            return 4;
         }
         if(builderSecondsLeft <= 0)
         {
            _loc2_ = roomEngine.getRoomObjectCount(roomSession.roomId,100);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = roomEngine.getRoomObjectWithIndex(roomSession.roomId,_loc3_,100);
               _loc1_ = roomSession.userDataManager.getUserDataByIndex(_loc4_.getId());
               if(_loc1_ != null && _loc1_.type == 1 && _loc1_.roomObjectId != roomSession.ownUserRoomId && !_loc1_.isModerator)
               {
                  return 6;
               }
               _loc3_++;
            }
         }
         return 0;
      }
      
      public function canPlaceWithBC() : Boolean
      {
         return getBuilderFurniPlaceableStatus() == 0;
      }
      
      private function updateRoom(param1:String, param2:String) : void
      {
         var _loc4_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_wall_type");
         var _loc5_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_floor_type");
         var _loc3_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_landscape_type");
         _loc4_ = _loc4_ && _loc4_.length > 0 ? _loc4_ : "101";
         _loc5_ = _loc5_ && _loc5_.length > 0 ? _loc5_ : "101";
         _loc3_ = _loc3_ && _loc3_.length > 0 ? _loc3_ : "1.1";
         switch(param1)
         {
            case "floor":
               _roomEngine.updateObjectRoom(_roomEngine.activeRoomId,param2,_loc4_,_loc3_,true);
               break;
            case "wallpaper":
               _roomEngine.updateObjectRoom(_roomEngine.activeRoomId,_loc5_,param2,_loc3_,true);
               break;
            case "landscape":
               _roomEngine.updateObjectRoom(_roomEngine.activeRoomId,_loc5_,_loc4_,param2,true);
               break;
            default:
               _roomEngine.updateObjectRoom(_roomEngine.activeRoomId,_loc5_,_loc4_,_loc3_,true);
         }
      }
      
      public function requestSelectedItemToMover(param1:_SafeCls_6078, param2:_SafeCls_5979, param3:Boolean = false) : void
      {
         var _loc6_:int = 0;
         if(!isDraggable(param2))
         {
            return;
         }
         var _loc4_:_SafeCls_6006;
         switch((_loc4_ = param2.product).productType)
         {
            case "s":
               _loc6_ = 10;
               break;
            case "i":
               _loc6_ = 20;
         }
         var _loc5_:Boolean = _roomEngine.initializeRoomObjectInsert("catalog",-param2.offerId,_loc6_,_loc4_.productClassId,_loc4_.extraParam ? _loc4_.extraParam.toString() : null,null,-1,-1,null,param3);
         if(_loc5_)
         {
            _offerInFurniPlacing = param2;
            _offerPlacingCallbackReceiver = param1;
            hideMainWindow();
            _SafeStr_6991 = true;
            _SafeStr_9849 = param3;
         }
      }
      
      private function onObjectSelected(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:_SafeCls_6113 = null;
         if(param1 == null)
         {
            return;
         }
         if(buildersClubEnabled && (!_SafeStr_2186 || !getCatalogNavigator("BUILDERS_CLUB").initialized))
         {
            init();
            refreshCatalogIndex("BUILDERS_CLUB");
         }
         if(param1.type == "REOE_SELECTED" && param1.category == 100)
         {
            _loc2_ = getUserDataForEvent(param1);
            if(_loc2_ != null)
            {
               events.dispatchEvent(new CatalogUserEvent("CATALOG_USER_SELECTED",_loc2_.webID,_loc2_.name));
            }
         }
      }
      
      private function onFriendBarSelectionEvent(param1:FriendBarSelectionEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc4_:_SafeCls_6078 = null;
         if(_SafeStr_6991 && param1.type == "FBVE_FRIEND_SELECTED")
         {
            resetPlacedOfferData(true);
            if(_offerInFurniPlacing == null || Boolean(_offerInFurniPlacing.disposed))
            {
               resetObjectMover();
               return;
            }
            _loc3_ = param1.friendId;
            _loc2_ = param1.friendName;
            _loc4_ = _offerPlacingCallbackReceiver;
            if(_loc4_ != null)
            {
               _loc4_.onDragAndDropDone(true,_loc2_);
            }
            resetObjectMover(false);
            cancelFurniInMover();
         }
      }
      
      private function getUserDataForEvent(param1:RoomEngineObjectEvent) : _SafeCls_6113
      {
         if(_roomSessionManager != null)
         {
            var _loc3_:IRoomSession = _roomSessionManager.getSession(param1.roomId);
         }
         return null;
      }
      
      private function onObjectPlaceOnUser(param1:RoomEngineObjectPlacedOnUserEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_6113 = null;
         var _loc3_:_SafeCls_6078 = null;
         if(_SafeStr_6991 && param1.type == "REOE_PLACED_ON_USER")
         {
            resetPlacedOfferData(true);
            if(_offerInFurniPlacing == null || Boolean(_offerInFurniPlacing.disposed))
            {
               resetObjectMover();
               return;
            }
            _loc4_ = null;
            _loc2_ = getUserDataForEvent(param1);
            if(_loc2_ != null)
            {
               _loc4_ = _loc2_.name;
            }
            _loc3_ = _offerPlacingCallbackReceiver;
            if(_loc3_ != null)
            {
               _loc3_.onDragAndDropDone(true,_loc4_);
            }
            resetObjectMover(false);
            cancelFurniInMover();
         }
      }
      
      private function onObjectPlacedInRoom(param1:RoomEngineObjectPlacedEvent) : void
      {
         var _loc7_:int = 0;
         var _loc2_:_SafeCls_6006 = null;
         var _loc5_:Boolean = false;
         if(_SafeStr_6991 && param1.type == "REOE_PLACED" && param1.placementSource == "catalog")
         {
            resetPlacedOfferData(true);
            if(_offerInFurniPlacing == null || Boolean(_offerInFurniPlacing.disposed))
            {
               resetObjectMover();
               return;
            }
            _loc7_ = param1.category;
            _loc2_ = _offerInFurniPlacing.product;
            _loc5_ = false;
            if(_loc7_ == 20)
            {
               switch(_loc2_.furnitureData.className)
               {
                  case "floor":
                  case "wallpaper":
                  case "landscape":
                     _loc5_ = param1.placedOnFloor || param1.placedOnWall;
                     break;
                  default:
                     _loc5_ = param1.placedInRoom;
               }
            }
            else
            {
               _loc5_ = param1.placedInRoom;
            }
            if(!_loc5_)
            {
               resetObjectMover();
               return;
            }
            _SafeStr_6644 = new PlacedObjectPurchaseData(param1.roomId,param1.objectId,param1.category,param1.wallLocation,param1.x,param1.y,param1.direction,_offerInFurniPlacing);
            var _loc6_:_SafeCls_6078 = _offerPlacingCallbackReceiver;
            if(_loc6_ != null)
            {
               null.onDragAndDropDone(true,null);
            }
            switch(_SafeStr_2773)
            {
               case "NORMAL":
                  if(_loc7_ == 10)
                  {
                     _roomEngine.addObjectFurniture(param1.roomId,param1.objectId,_loc2_.productClassId,new Vector3d(param1.x,param1.y,param1.z),new Vector3d(param1.direction,0,0),0,new _SafeCls_2044());
                  }
                  else if(_loc7_ == 20)
                  {
                     switch(_loc2_.furnitureData.className)
                     {
                        case "floor":
                        case "wallpaper":
                        case "landscape":
                           updateRoom(_loc2_.furnitureData.className,_loc2_.extraParam);
                           break;
                        default:
                           _roomEngine.addObjectWallItem(param1.roomId,param1.objectId,_loc2_.productClassId,new Vector3d(param1.x,param1.y,param1.z),new Vector3d(param1.direction * 45,0,0),0,param1.instanceData,0);
                     }
                  }
                  var _loc4_:IRoomObjectController = _roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category) as IRoomObjectController;
                  if(_loc4_)
                  {
                     null.getModelController().setNumber("furniture_alpha_multiplier",0.5);
                  }
                  break;
               case "BUILDERS_CLUB":
                  var _loc8_:int = _offerInFurniPlacing.page.pageId;
                  if(_loc8_ == -12345678)
                  {
                     var _loc3_:Vector.<_SafeCls_6031> = currentCatalogNavigator.getNodesByOfferId(_offerInFurniPlacing.offerId,true);
                  }
                  switch(_loc7_ - 10)
                  {
                     case 0:
                        send(new _SafeCls_383(0,_offerInFurniPlacing.offerId,_loc2_.extraParam,param1.x,param1.y,param1.direction));
                        break;
                     case 10:
                        send(new _SafeCls_1047(0,_offerInFurniPlacing.offerId,_loc2_.extraParam,param1.wallLocation));
                  }
                  if(_SafeStr_9849)
                  {
                     requestSelectedItemToMover(null,_offerInFurniPlacing,true);
                     break;
                  }
                  toggleBuilderCatalog();
            }
         }
      }
      
      private function resetObjectMover(param1:Boolean = true) : void
      {
         if(param1 && _SafeStr_6991)
         {
            showMainWindow();
         }
         _SafeStr_6991 = false;
         _offerPlacingCallbackReceiver = null;
      }
      
      public function syncPlacedOfferWithPurchase(param1:_SafeCls_5979) : void
      {
         if(_SafeStr_6644)
         {
            if(_SafeStr_6644.offerId != param1.offerId)
            {
               resetPlacedOfferData();
            }
         }
      }
      
      public function resetPlacedOfferData(param1:Boolean = false) : void
      {
         if(!param1)
         {
            resetObjectMover();
         }
         if(_SafeStr_6644 != null)
         {
            if(_SafeStr_6644.category == 10)
            {
               _roomEngine.disposeObjectFurniture(_SafeStr_6644.roomId,_SafeStr_6644.objectId);
            }
            else if(_SafeStr_6644.category == 20)
            {
               switch(_SafeStr_6644.furniData.className)
               {
                  case "floor":
                  case "wallpaper":
                  case "landscape":
                     updateRoom("reset","");
                     break;
                  default:
                     _roomEngine.disposeObjectWallItem(_SafeStr_6644.roomId,_SafeStr_6644.objectId);
               }
            }
            else
            {
               _roomEngine.deleteRoomObject(_SafeStr_6644.objectId,_SafeStr_6644.category);
            }
            _SafeStr_6644.dispose();
            _SafeStr_6644 = null;
         }
      }
      
      public function cancelFurniInMover() : void
      {
         if(_offerInFurniPlacing != null)
         {
            _roomEngine.cancelRoomObjectInsert();
            _SafeStr_6991 = false;
            _offerInFurniPlacing = null;
         }
      }
      
      public function get collectorHub() : _SafeCls_6099
      {
         return _SafeStr_6677;
      }
      
      public function get specialItemsController() : SpecialItemsController
      {
         return _SafeStr_9305;
      }
      
      public function itemAddedToInventory(param1:int, param2:int, param3:int) : void
      {
         var _loc8_:* = 0;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc9_:String = null;
         var _loc4_:String = null;
         if(_SafeStr_6644 != null && _SafeStr_6644.productClassId == param1)
         {
            if(_SafeStr_6644.roomId == _roomEngine.activeRoomId)
            {
               _loc8_ = param2;
               param3 = _SafeStr_6644.category;
               _loc6_ = _SafeStr_6644.wallLocation;
               _loc5_ = _SafeStr_6644.x;
               _loc7_ = _SafeStr_6644.y;
               _loc10_ = _SafeStr_6644.direction;
               switch(param3 - 2)
               {
                  case 0:
                     _loc9_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_wall_type");
                     if(_SafeStr_6644.extraParameter != _loc9_)
                     {
                        send(new _SafeCls_1187(_loc8_));
                     }
                     break;
                  case 1:
                     _loc11_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_floor_type");
                     if(_SafeStr_6644.extraParameter != _loc11_)
                     {
                        send(new _SafeCls_1187(_loc8_));
                     }
                     break;
                  case 2:
                     _loc4_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_landscape_type");
                     if(_SafeStr_6644.extraParameter != _loc4_)
                     {
                        send(new _SafeCls_1187(_loc8_));
                     }
                     break;
                  default:
                     send(new _SafeCls_839(_loc8_,param3,_loc6_,_loc5_,_loc7_,_loc10_));
               }
               resetPlacedOfferData();
            }
         }
      }
      
      public function setImageFromAsset(param1:_SafeCls_5959, param2:String, param3:Function) : void
      {
         if(!param2 || !assets)
         {
            return;
         }
         var _loc4_:BitmapDataAsset = assets.getAssetByName(param2) as BitmapDataAsset;
         if(_loc4_ == null)
         {
            retrievePreviewAsset(param2,param3);
            return;
         }
         if(param1)
         {
            HabboCatalog.setElementImageCentered(param1,_loc4_.content as BitmapData);
         }
      }
      
      public function get imageGalleryHost() : String
      {
         return getProperty("image.library.catalogue.url");
      }
      
      private function retrievePreviewAsset(param1:String, param2:Function) : void
      {
         if(!param1 || !assets)
         {
            return;
         }
         var _loc5_:String = imageGalleryHost + param1 + ".png";
         var _loc3_:URLRequest = new URLRequest(_loc5_);
         var _loc4_:AssetLoaderStruct = assets.loadAssetFromFile(param1,_loc3_,"image/png");
         if(!_loc4_)
         {
            return;
         }
         if(param2 != null)
         {
            _loc4_.addEventListener("AssetLoaderEventComplete",param2);
         }
      }
      
      private function showMainWindow() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _SafeStr_6560 != null && _SafeStr_6560.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_SafeStr_6560);
            }
         }
      }
      
      private function hideMainWindow() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _SafeStr_6560 != null && _SafeStr_6560.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null && !_SafeStr_8126)
            {
               _loc1_.removeChild(_SafeStr_6560);
               if(_SafeStr_6611 != null)
               {
                  _SafeStr_6611.catalogWindowClosed();
               }
            }
            _SafeStr_8126 = false;
         }
      }
      
      private function mainWindowVisible() : Boolean
      {
         return _windowManager != null && _SafeStr_6560 != null && _SafeStr_6560.parent != null;
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_SafeStr_6732 != null)
         {
            _SafeStr_6732.updatePreviewRoomView();
         }
         if(getTimer() - _builderMembershipDisplayUpdateTime > 500)
         {
            _loc3_ = builderSecondsLeft;
            _loc2_ = builderSecondsLeftWithGrace;
            if(_loc3_ > -3 && _loc3_ < 200 || _loc2_ > -3 && _loc2_ < 200)
            {
               refreshBuilderStatus();
            }
         }
      }
      
      public function onGuildMemberships(param1:_SafeCls_766) : void
      {
         if(_SafeStr_7144)
         {
            _SafeStr_7144.onGuildMembershipsMessageEvent(param1);
         }
      }
      
      private function onSnowWarGameTokenOffer(param1:SnowWarGameTokensMessageEvent) : void
      {
         var _loc3_:SnowWarGameTokensMessageParser = param1.getParser();
         disposeSnowWarTokens();
         for each(var _loc2_ in _loc3_.offers)
         {
            if(_loc2_.localizationId == "GET_SNOWWAR_TOKENS")
            {
               _SafeStr_7329 = new GameTokensOffer(_loc2_.offerId,_loc2_.localizationId,_loc2_.priceInCredits,_loc2_.priceInActivityPoints,_loc2_.activityPointType);
            }
            else if(_loc2_.localizationId == "GET_SNOWWAR_TOKENS2")
            {
               _SafeStr_7310 = new GameTokensOffer(_loc2_.offerId,_loc2_.localizationId,_loc2_.priceInCredits,_loc2_.priceInActivityPoints,_loc2_.activityPointType);
            }
            else if(_loc2_.localizationId == "GET_SNOWWAR_TOKENS3")
            {
               _SafeStr_7289 = new GameTokensOffer(_loc2_.offerId,_loc2_.localizationId,_loc2_.priceInCredits,_loc2_.priceInActivityPoints,_loc2_.activityPointType);
            }
         }
      }
      
      public function buySnowWarTokensOffer(param1:String) : void
      {
         if(param1 == "GET_SNOWWAR_TOKENS" && _SafeStr_7329)
         {
            showPurchaseConfirmation(_SafeStr_7329,-1,_SafeStr_7329.localizationId);
         }
         else if(param1 == "GET_SNOWWAR_TOKENS2" && _SafeStr_7310)
         {
            showPurchaseConfirmation(_SafeStr_7310,-1,_SafeStr_7310.localizationId);
         }
         else if(param1 == "GET_SNOWWAR_TOKENS3" && _SafeStr_7289)
         {
            showPurchaseConfirmation(_SafeStr_7289,-1,_SafeStr_7289.localizationId);
         }
         else
         {
            _communication.connection.send(new GetSnowWarGameTokensOfferComposer());
         }
      }
      
      public function verifyClubLevel(param1:int = 1) : Boolean
      {
         if(_sessionDataManager.clubLevel >= param1)
         {
            return true;
         }
         openClubCenter();
         return false;
      }
      
      public function openClubCenter() : void
      {
         context.createLinkEvent("habboUI/open/hccenter");
      }
      
      public function openVault() : void
      {
         context.createLinkEvent("habboUI/open/vault");
      }
      
      private function onGuildVisualSettingsChanged(param1:GuildSettingsChangedInManageEvent) : void
      {
         if(_SafeStr_7144)
         {
            _SafeStr_7144.onGuildVisualSettingsChanged(param1.guildId);
         }
      }
      
      public function get avatarEditor() : _SafeCls_4384
      {
         return _avatarEditor;
      }
      
      public function checkGiftable(param1:_SafeCls_5979) : void
      {
         send(new _SafeCls_676(param1.offerId));
      }
      
      public function rememberPageDuringVipPurchase(param1:int) : void
      {
         var _loc2_:_SafeCls_6031 = currentCatalogNavigator.getNodeById(param1);
         if(_loc2_)
         {
            _SafeStr_7334 = _loc2_.pageName;
         }
         else
         {
            _SafeStr_7334 = "frontpage";
         }
      }
      
      public function forgetPageDuringVipPurchase() : void
      {
         _SafeStr_7334 = null;
         _SafeStr_8126 = false;
      }
      
      public function doNotCloseAfterVipPurchase() : void
      {
         _SafeStr_8126 = _SafeStr_7334 != null;
      }
      
      private function initBundleDiscounts() : void
      {
         sendGetBundleDiscountRuleset();
      }
      
      private function sendGetBundleDiscountRuleset() : void
      {
         send(new _SafeCls_686());
      }
      
      public function sendGetProductOffer(param1:int) : void
      {
         send(new _SafeCls_1077(param1));
      }
      
      private function onBundleDiscountRulesetMessageEvent(param1:_SafeCls_989) : void
      {
         var _loc2_:_SafeCls_1501 = param1.getParser();
         _bundleDiscountRuleset = _loc2_.bundleDiscountRuleset;
         _utils.resolveBundleDiscountFlatPriceSteps();
      }
      
      private function onLimitedEditionSoldOut(param1:_SafeCls_401) : void
      {
         _windowManager.alert("${catalog.alert.limited_edition_sold_out.title}","${catalog.alert.limited_edition_sold_out.message}",0,alertDialogEventProcessor);
         if(_SafeStr_6584 != null)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      private function onProductOffer(param1:_SafeCls_1006) : void
      {
         var _loc6_:_SafeCls_5982 = null;
         var _loc3_:_SafeCls_1350 = param1.getParser();
         var _loc4_:_SafeCls_1811 = _loc3_.offerData;
         if(!_loc4_ || _loc4_.products.length == 0)
         {
            return;
         }
         var _loc5_:_SafeCls_2042 = _loc4_.products[0];
         if(_loc5_.uniqueLimitedItem)
         {
            _SafeStr_6611.currentPage.updateLimitedItemsLeft(_loc4_.offerId,_loc5_.uniqueLimitedItemsLeft);
         }
         var _loc7_:Vector.<_SafeCls_6006> = new Vector.<_SafeCls_6006>(0);
         var _loc8_:_SafeCls_6043 = getProductData(_loc4_.localizationId);
         for each(_loc5_ in _loc4_.products)
         {
            _loc6_ = getFurnitureData(_loc5_.furniClassId,_loc5_.productType);
            _loc7_.push(new Product(_loc5_.productType,_loc5_.furniClassId,_loc5_.extraParam,_loc5_.productCount,_loc8_,_loc6_,this,_loc5_.uniqueLimitedItem,_loc5_.uniqueLimitedItemSeriesSize,_loc5_.uniqueLimitedItemsLeft));
         }
         var _loc2_:Offer = new Offer(_loc4_.offerId,_loc4_.localizationId,_loc4_.isRent,_loc4_.priceInCredits,_loc4_.priceInActivityPoints,_loc4_.activityPointType,_loc4_.priceInSilver,_loc4_.giftable,_loc4_.clubLevel,_loc7_,_loc4_.bundlePurchaseAllowed,this);
         if(!isOfferCompatibleWithCurrentMode(_loc2_))
         {
            _loc2_.dispose();
            return;
         }
         if(_SafeStr_6611 && _SafeStr_6611.currentPage)
         {
            _loc2_.page = _SafeStr_6611.currentPage;
            _SafeStr_6611.currentPage.dispatchWidgetEvent(new SelectProductEvent(_loc2_));
            if(_loc2_.product && _loc2_.product.productType == "i")
            {
               _SafeStr_6611.currentPage.dispatchWidgetEvent(new SetExtraPurchaseParameterEvent(_loc2_.product.extraParam));
            }
            if(_SafeStr_6991 && _offerInFurniPlacing)
            {
               _offerInFurniPlacing = _loc2_;
            }
         }
      }
      
      private function onBuildersClubSubscriptionStatus(param1:_SafeCls_241) : void
      {
         var _loc2_:_SafeCls_1880 = param1.getParser();
         _SafeStr_9395 = _loc2_.furniLimit;
         _SafeStr_9868 = _loc2_.maxFurniLimit;
         _SafeStr_8811 = _loc2_.secondsLeft;
         _builderMembershipUpdateTime = getTimer();
         _SafeStr_9332 = _loc2_.secondsLeftWithGrace;
         if(ExternalInterface.available)
         {
            ExternalInterface.call("FlashExternalInterface.updateBuildersClub",_SafeStr_8811 > 0);
         }
         if(currentPage != null)
         {
            currentPage.dispatchWidgetEvent(new CatalogWidgetBuilderSubscriptionUpdatedEvent());
         }
         refreshBuilderStatus();
      }
      
      private function onBuildersClubFurniCount(param1:_SafeCls_202) : void
      {
         _SafeStr_9409 = param1.getParser().furniCount;
         if(currentPage != null)
         {
            currentPage.dispatchWidgetEvent(new CatalogWidgetBuilderSubscriptionUpdatedEvent());
         }
         refreshBuilderStatus();
      }
      
      private function refreshBuilderStatus() : void
      {
         var _loc4_:Number = _SafeStr_8811 - (getTimer() - _builderMembershipUpdateTime) / 1000;
         var _loc2_:Number = _SafeStr_9332 - (getTimer() - _builderMembershipUpdateTime) / 1000;
         if(_SafeStr_9068 && _loc4_ <= 0 && _loc2_ > 0)
         {
            events.dispatchEvent(new CatalogEvent("CATALOG_BUILDER_MEMBERSHIP_IN_GRACE"));
         }
         else if(_SafeStr_8965 && _loc2_ <= 0)
         {
            events.dispatchEvent(new CatalogEvent("CATALOG_BUILDER_MEMBERSHIP_EXPIRED"));
         }
         _SafeStr_9068 = _loc4_ > 0;
         _SafeStr_8965 = _loc2_ > 0;
         var _loc3_:String = "builder.header.status." + (_SafeStr_9068 ? "member" : (_SafeStr_8965 ? "grace" : "trial"));
         var _loc5_:String = _localization.getLocalization(_loc3_);
         _localization.registerParameter("builder.header.title","bcstatus",_loc5_);
         var _loc1_:String = _SafeStr_9068 ? FriendlyTime.getFriendlyTime(_localization,_loc4_) : (_SafeStr_8965 ? FriendlyTime.getFriendlyTime(_localization,_loc2_) : _loc5_);
         _localization.registerParameter("builder.header.status.membership","duration","<font color=\"#ff8d00\"><b>" + _loc1_ + "</b></font>");
         _localization.registerParameter("builder.header.status.limit","count","<font color=\"#ff8d00\"><b>" + _SafeStr_9409 + "</b></font>");
         _localization.registerParameter("builder.header.status.limit","limit","<font color=\"#ff8d00\"><b>" + _SafeStr_9395 + "</b></font>");
         _builderMembershipDisplayUpdateTime = getTimer();
      }
      
      public function get bundleDiscountEnabled() : Boolean
      {
         return _SafeStr_2773 != "BUILDERS_CLUB";
      }
      
      public function get bundleDiscountRuleset() : _SafeCls_1958
      {
         return _bundleDiscountRuleset;
      }
      
      public function get multiplePurchaseEnabled() : Boolean
      {
         return getBoolean("catalog.multiple.purchase.enabled") && _SafeStr_2773 != "BUILDERS_CLUB";
      }
      
      public function get newAdditionsPageOpenDisabled() : Boolean
      {
         return getBoolean("catalog.new.additions.page.open.disabled");
      }
      
      public function showVipBenefits() : void
      {
         if(!_utils)
         {
            init();
         }
         if(_utils)
         {
            if(!getCatalogNavigator("NORMAL").initialized)
            {
               refreshCatalogIndex("NORMAL");
            }
            _utils.showVipBenefits();
         }
      }
      
      public function get currentPage() : _SafeCls_6075
      {
         return _SafeStr_6611?.currentPage;
      }
      
      public function displayProductIcon(param1:String, param2:int, param3:_SafeCls_6139) : void
      {
         _utils.displayProductIcon(param1,param2,param3);
      }
      
      public function openRentConfirmationWindow(param1:_SafeCls_5982, param2:Boolean, param3:int = -1, param4:int = -1, param5:Boolean = false) : void
      {
         if(_SafeStr_7994 == null)
         {
            _SafeStr_7994 = new RentConfirmationWindow(this);
         }
         _SafeStr_7994.show(param1,param2,param3,param4,param5);
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_7276;
      }
      
      public function get linkPattern() : String
      {
         return "catalog/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "open":
               if(_loc2_.length > 2)
               {
                  openCatalogPage(_loc2_[2]);
                  break;
               }
               openCatalog();
               break;
            case "warehouse":
               if(_loc2_.length > 2)
               {
                  openCatalogPage(_loc2_[2],"BUILDERS_CLUB");
                  break;
               }
               toggleCatalog("BUILDERS_CLUB",true);
               break;
            case "club_buy":
               openClubCenter();
               break;
            default:
               _SafeCls_48.log("Catalog unknown link-type receive: " + _loc2_[1]);
         }
      }
      
      public function get inventory() : _SafeCls_4308
      {
         return _inventory;
      }
      
      public function get mainContainer() : _SafeCls_5986
      {
         return _SafeStr_6560;
      }
      
      public function toggleBuilderCatalog() : void
      {
         toggleCatalog("BUILDERS_CLUB");
      }
      
      public function get catalogType() : String
      {
         return _SafeStr_2773;
      }
      
      public function getCatalogNavigator(param1:String) : _SafeCls_5957
      {
         return _catalogNavigators != null ? _catalogNavigators[param1] : null;
      }
      
      public function get currentCatalogNavigator() : _SafeCls_5957
      {
         return getCatalogNavigator(_SafeStr_2773);
      }
      
      public function get builderFurniLimit() : int
      {
         return _SafeStr_9395;
      }
      
      public function get builderFurniCount() : int
      {
         return _SafeStr_9409;
      }
      
      public function get builderMaxFurniLimit() : int
      {
         return _SafeStr_9868;
      }
      
      public function get builderSecondsLeft() : Number
      {
         return _SafeStr_8811 - (getTimer() - _builderMembershipUpdateTime) / 1000;
      }
      
      public function get builderSecondsLeftWithGrace() : Number
      {
         return _SafeStr_9332 - (getTimer() - _builderMembershipUpdateTime) / 1000;
      }
      
      public function getOfferCenter(param1:IOfferExtension) : IOfferCenter
      {
         if(_offerCenter == null)
         {
            _offerCenter = new OfferCenter(windowManager,assets,this);
         }
         _offerCenter.offerExtension = param1;
         return _offerCenter;
      }
      
      public function isNewIdentity() : Boolean
      {
         return getInteger("new.identity",0) > 0;
      }
      
      public function useNonTabbedCatalog() : Boolean
      {
         return getBoolean("client.desktop.use.non.tabbed.catalog");
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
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
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_169 = "_-D21"
 * @identifier _SafeCls_202 = "_-T1w"
 * @identifier _SafeCls_214 = "_-P1g"
 * @identifier _SafeCls_241 = "_-kp"
 * @identifier _SafeCls_298 = "_-P17"
 * @identifier _SafeCls_346 = "_-D1P"
 * @identifier _SafeCls_354 = "_-52l"
 * @identifier _SafeCls_365 = "_-H1Y"
 * @identifier _SafeCls_377 = "_-c1y"
 * @identifier _SafeCls_383 = "_-X9"
 * @identifier _SafeCls_401 = "_-M10"
 * @identifier _SafeCls_402 = "_-L1j"
 * @identifier _SafeCls_408 = "_-M2m"
 * @identifier _SafeCls_418 = "_-f1U"
 * @identifier _SafeCls_427 = "_-92F"
 * @identifier _SafeCls_508 = "_-62t"
 * @identifier _SafeCls_542 = "_-z1H"
 * @identifier _SafeCls_550 = "_-x1p"
 * @identifier _SafeCls_553 = "_-v1Z"
 * @identifier _SafeCls_555 = "_-HY"
 * @identifier _SafeCls_572 = "_-812"
 * @identifier _SafeCls_580 = "_-71z"
 * @identifier _SafeCls_585 = "_-x1y"
 * @identifier _SafeCls_609 = "_-Y1G"
 * @identifier _SafeCls_615 = "_-528"
 * @identifier _SafeCls_627 = "_-O25"
 * @identifier _SafeCls_667 = "_-Lc"
 * @identifier _SafeCls_676 = "_-HL"
 * @identifier _SafeCls_686 = "_-yO"
 * @identifier _SafeCls_687 = "_-51J"
 * @identifier _SafeCls_716 = "_-F0"
 * @identifier _SafeCls_724 = "_-i1B"
 * @identifier _SafeCls_764 = "_-M1u"
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_788 = "_-L2M"
 * @identifier _SafeCls_803 = "_-h1E"
 * @identifier _SafeCls_809 = "_-o1j"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_839 = "_-s1q"
 * @identifier _SafeCls_853 = "_-62Q"
 * @identifier _SafeCls_868 = "_-Sh"
 * @identifier _SafeCls_924 = "_-J2G"
 * @identifier _SafeCls_955 = "_-y2"
 * @identifier _SafeCls_978 = "_-HG"
 * @identifier _SafeCls_982 = "_-Gz"
 * @identifier _SafeCls_989 = "_-PO"
 * @identifier _SafeCls_994 = "_-91W"
 * @identifier _SafeCls_995 = "_-N1S"
 * @identifier _SafeCls_1006 = "_-y6"
 * @identifier _SafeCls_1047 = "_-Lb"
 * @identifier _SafeCls_1050 = "_-62k"
 * @identifier _SafeCls_1064 = "_-V1b"
 * @identifier _SafeCls_1076 = "_-Tm"
 * @identifier _SafeCls_1077 = "_-WO"
 * @identifier _SafeCls_1082 = "_-Z12"
 * @identifier _SafeCls_1095 = "_-M1P"
 * @identifier _SafeCls_1098 = "_-9O"
 * @identifier _SafeCls_1109 = "_-51Z"
 * @identifier _SafeCls_1113 = "_-92D"
 * @identifier _SafeCls_1128 = "_-D"
 * @identifier _SafeCls_1131 = "_-11s"
 * @identifier _SafeCls_1135 = "_-d1L"
 * @identifier _SafeCls_1142 = "_-Uv"
 * @identifier _SafeCls_1178 = "_-M2f"
 * @identifier _SafeCls_1179 = "_-WF"
 * @identifier _SafeCls_1187 = "_-C2I"
 * @identifier _SafeCls_1188 = "_-cJ"
 * @identifier _SafeCls_1204 = "_-SG"
 * @identifier _SafeCls_1212 = "_-61q"
 * @identifier _SafeCls_1220 = "_-em"
 * @identifier _SafeCls_1221 = "_-I1O"
 * @identifier _SafeCls_1249 = "_-5i"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1271 = "_-21J"
 * @identifier _SafeCls_1292 = "_-JS"
 * @identifier _SafeCls_1316 = "_-l1U"
 * @identifier _SafeCls_1347 = "_-Na"
 * @identifier _SafeCls_1350 = "_-pM"
 * @identifier _SafeCls_1355 = "_-O16"
 * @identifier _SafeCls_1409 = "_-R1x"
 * @identifier _SafeCls_1411 = "_-vX"
 * @identifier _SafeCls_1453 = "_-41a"
 * @identifier _SafeCls_1501 = "_-6P"
 * @identifier _SafeCls_1554 = "_-n1V"
 * @identifier _SafeCls_1577 = "_-V1N"
 * @identifier _SafeCls_1580 = "_-i1k"
 * @identifier _SafeCls_1616 = "_-71I"
 * @identifier _SafeCls_1650 = "_-t12"
 * @identifier _SafeCls_1651 = "_-TM"
 * @identifier _SafeCls_1656 = "_-qT"
 * @identifier _SafeCls_1667 = "_-lU"
 * @identifier _SafeCls_1737 = "_-b1v"
 * @identifier _SafeCls_1750 = "_-mY"
 * @identifier _SafeCls_1782 = "_-N1E"
 * @identifier _SafeCls_1811 = "_-O2E"
 * @identifier _SafeCls_1812 = "_-J1f"
 * @identifier _SafeCls_1828 = "_-Se"
 * @identifier _SafeCls_1831 = "_-A2O"
 * @identifier _SafeCls_1880 = "_-G1P"
 * @identifier _SafeCls_1902 = "_-52T"
 * @identifier _SafeCls_1929 = "_-x1W"
 * @identifier _SafeCls_1958 = "_-iN"
 * @identifier _SafeCls_1990 = "_-j1e"
 * @identifier _SafeCls_2042 = "_-k1E"
 * @identifier _SafeCls_2044 = "_-K1o"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_4307 = "_-21k"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4384 = "_-z1L"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5957 = "_-Z1B"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_5999 = "_-924"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6031 = "_-Cr"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6060 = "_-m0"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6073 = "_-L2l"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6078 = "_-wH"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6099 = "_-ue"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_170 = "_-B2u"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafePkg_355 = "_-fM"
 * @identifier _SafePkg_385 = "_-B2x"
 * @identifier _SafePkg_554 = "_-Ig"
 * @identifier _SafePkg_573 = "_-c1J"
 * @identifier _SafePkg_616 = "_-L1g"
 * @identifier _SafePkg_1348 = "_-A16"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1410 = "_-z1F"
 * @identifier _SafePkg_1454 = "_-G1g"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_2773 = "_-524"
 * @identifier _SafeStr_2974 = "_-t1U"
 * @identifier _SafeStr_3844 = "_-JL"
 * @identifier _SafeStr_6560 = "_-J2f"
 * @identifier _SafeStr_6584 = "_-lo"
 * @identifier _SafeStr_6611 = "_-gB"
 * @identifier _SafeStr_6641 = "_-XP"
 * @identifier _SafeStr_6644 = "_-7F"
 * @identifier _SafeStr_6670 = "_-F1z"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_6731 = "_-H18"
 * @identifier _SafeStr_6732 = "_-71l"
 * @identifier _SafeStr_6856 = "_-gq"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_6991 = "_-22U"
 * @identifier _SafeStr_7014 = "_-72k"
 * @identifier _SafeStr_7144 = "_-o1P"
 * @identifier _SafeStr_7268 = "_-12a"
 * @identifier _SafeStr_7276 = "_-cC"
 * @identifier _SafeStr_7289 = "_-Wf"
 * @identifier _SafeStr_7310 = "_-420"
 * @identifier _SafeStr_7329 = "_-P1b"
 * @identifier _SafeStr_7334 = "_-wV"
 * @identifier _SafeStr_7446 = "_-G2K"
 * @identifier _SafeStr_7564 = "_-2g"
 * @identifier _SafeStr_7710 = "_-O1J"
 * @identifier _SafeStr_7994 = "_-G1k"
 * @identifier _SafeStr_8126 = "_-O2J"
 * @identifier _SafeStr_8171 = "_-U14"
 * @identifier _SafeStr_8398 = "_-Gk"
 * @identifier _SafeStr_8492 = "_-lS"
 * @identifier _SafeStr_8540 = "_-E2Z"
 * @identifier _SafeStr_8731 = "_-r1F"
 * @identifier _SafeStr_8811 = "_-u1d"
 * @identifier _SafeStr_8965 = "_-52A"
 * @identifier _SafeStr_9006 = "_-n1U"
 * @identifier _SafeStr_9037 = "_-D2n"
 * @identifier _SafeStr_9068 = "_-N2b"
 * @identifier _SafeStr_9114 = "_-e1j"
 * @identifier _SafeStr_9274 = "_-r1M"
 * @identifier _SafeStr_9299 = "_-WX"
 * @identifier _SafeStr_9305 = "_-O2h"
 * @identifier _SafeStr_9332 = "_-821"
 * @identifier _SafeStr_9391 = "_-38"
 * @identifier _SafeStr_9395 = "_-V1z"
 * @identifier _SafeStr_9409 = "_-U1g"
 * @identifier _SafeStr_9620 = "_-AD"
 * @identifier _SafeStr_9792 = "_-q1x"
 * @identifier _SafeStr_9797 = "_-22V"
 * @identifier _SafeStr_9849 = "_-E1v"
 * @identifier _SafeStr_9868 = "_-Sz"
 */
