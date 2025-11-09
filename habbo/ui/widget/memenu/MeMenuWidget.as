package com.sulake.habbo.ui.widget.memenu
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.MeMenuWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetAvatarEditorUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDanceUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetHabboClubUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetMiniMailUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPurseUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomEngineUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSettingsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetToolbarClickedUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetTutorialEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEffectsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetWaveUpdateEvent;
   import com.sulake.habbo.ui.widget.memenu.chatsettings.MeMenuChatSettingsView;
   import com.sulake.habbo.ui.widget.memenu.soundsettings.MeMenuSoundSettingsView;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMeMenuMessage;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MeMenuWidget extends RoomWidgetBase
   {
      
      public static const MAIN_VIEW:String = "me_menu_top_view";
      
      public static const MY_CLOTHES_VIEW:String = "me_menu_my_clothes_view";
      
      public static const _SafeStr_11004:String = "me_menu_dance_moves_view";
      
      public static const _SafeStr_10617:String = "me_menu_settings_view";
      
      public static const SOUND_SETTINGS_VIEW:String = "me_menu_sound_settings";
      
      public static const CHAT_SETTINGS_VIEW:String = "me_menu_chat_settings";
      
      private static const DEFAULT_VIEW_LOCATION_BOTTOM:Point = new Point(95,440);
      
      private var _SafeStr_6591:IMeMenuView;
      
      private var _SafeStr_6552:_SafeCls_5986;
      
      private var _SafeStr_8844:int = 0;
      
      private var _SafeStr_10015:int = 0;
      
      private var _SafeStr_10154:int = 0;
      
      private var _SafeStr_9492:Boolean = false;
      
      private var _SafeStr_9377:int = 0;
      
      private var _SafeStr_8884:Boolean = false;
      
      private var _SafeStr_9560:Boolean = false;
      
      private var _SafeStr_7283:Boolean = false;
      
      private var _SafeStr_9447:Boolean = false;
      
      private var _SafeStr_9921:int = 0;
      
      private var _SafeStr_8016:Boolean = false;
      
      private var _config:_SafeCls_53;
      
      private var _SafeStr_2533:int;
      
      public function MeMenuWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53)
      {
         super(param1,param2,param3,param4);
         _config = param5;
         if(ExternalInterface.available)
         {
            _SafeStr_9447 = param5.getBoolean("client.minimail.embed.enabled");
         }
         (param1 as MeMenuWidgetHandler).widget = this;
         changeView("me_menu_top_view");
         hide();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide();
         if(_SafeStr_6591 != null)
         {
            _SafeStr_6591.dispose();
            _SafeStr_6591 = null;
         }
         _SafeStr_6552 = null;
         _config = null;
         super.dispose();
      }
      
      public function get handler() : MeMenuWidgetHandler
      {
         return _SafeStr_6562 as MeMenuWidgetHandler;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _SafeStr_6552;
      }
      
      private function get mainContainer() : _SafeCls_5986
      {
         var _loc1_:IAsset = null;
         if(_SafeStr_6552 == null)
         {
            _loc1_ = _assets.getAssetByName("memenu");
            if(_loc1_)
            {
               _SafeStr_6552 = windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
            }
         }
         if(_SafeStr_6552)
         {
            return _SafeStr_6552.findChildByTag("MAIN_CONTENT") as _SafeCls_5986;
         }
         return null;
      }
      
      public function changeView(param1:String) : void
      {
         var _loc2_:IMeMenuView = null;
         switch(param1)
         {
            case "me_menu_top_view":
               _loc2_ = new MeMenuMainView(config);
               break;
            case "me_menu_dance_moves_view":
               _loc2_ = new MeMenuDanceView();
               break;
            case "me_menu_settings_view":
               _loc2_ = new MeMenuSettingsMenuView();
               break;
            case "me_menu_sound_settings":
               _loc2_ = new MeMenuSoundSettingsView();
               break;
            case "me_menu_chat_settings":
               _loc2_ = new MeMenuChatSettingsView();
               break;
            default:
               _SafeCls_48.log("Me Menu Change view: unknown view: " + param1);
         }
         if(_loc2_ != null)
         {
            if(_SafeStr_6591)
            {
               _SafeStr_6591.dispose();
               _SafeStr_6591 = null;
            }
            _SafeStr_6591 = _loc2_;
            _SafeStr_6591.init(this,param1);
            mainContainer.removeChildAt(0);
            mainContainer.addChildAt(_SafeStr_6591.window,0);
            _SafeStr_6552.visible = true;
            _SafeStr_6552.activate();
         }
         updateSize();
      }
      
      public function updateSize() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Rectangle = null;
         if(_SafeStr_6591 && _SafeStr_6591.window && _SafeStr_6552)
         {
            _loc1_ = 5;
            _SafeStr_6591.window.position = new Point(_loc1_,_loc1_);
            mainContainer.width = _SafeStr_6591.window.width + _loc1_ * 2;
            mainContainer.height = _SafeStr_6591.window.height + _loc1_ * 2;
            if(_config.getBoolean("simple.memenu.enabled") && handler && handler.container && handler.container.toolbar)
            {
               _loc2_ = handler.container.toolbar.getRect();
               _SafeStr_6552.x = _loc2_.right + _loc1_;
               _SafeStr_6552.y = _loc2_.bottom - _SafeStr_6552.height;
            }
            else
            {
               _SafeStr_6552.x = DEFAULT_VIEW_LOCATION_BOTTOM.x;
               _SafeStr_6552.y = DEFAULT_VIEW_LOCATION_BOTTOM.y - mainContainer.height;
            }
         }
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWMMUE_new_mini_mail",onMiniMailUpdate);
         param1.addEventListener("RWMMUE_unread_mini_mail",onMiniMailUpdate);
         param1.addEventListener("RWUE_WAVE",onWaveEvent);
         param1.addEventListener("RWUE_DANCE",onDanceEvent);
         param1.addEventListener("RWUEUE_UPDATE_EFFECTS",onUpdateEffects);
         param1.addEventListener("RWUE_REQUEST_ME_MENU_TOOLBAR_CLICKED",onToolbarClicked);
         param1.addEventListener("RWUE_AVATAR_EDITOR_CLOSED",onAvatarEditorClosed);
         param1.addEventListener("RWUE_HIDE_AVATAR_EDITOR",onHideAvatarEditor);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",onAvatarDeselected);
         param1.addEventListener("RWBIUE_HABBO_CLUB",onHabboClubEvent);
         param1.addEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.addEventListener("RWSUE_SETTINGS",onSettingsUpdate);
         param1.addEventListener("HHTPNUFWE_AE_STARTED",onTutorialEvent);
         param1.addEventListener("HHTPNUFWE_AE_HIGHLIGHT",onTutorialEvent);
         param1.addEventListener("RWPUE_CREDIT_BALANCE",onCreditBalance);
         param1.addEventListener("RWREUE_NORMAL_MODE",onNormalMode);
         param1.addEventListener("RWREUE_GAME_MODE",onGameMode);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWUE_WAVE",onWaveEvent);
         param1.removeEventListener("RWUE_DANCE",onDanceEvent);
         param1.removeEventListener("RWUEUE_UPDATE_EFFECTS",onUpdateEffects);
         param1.removeEventListener("RWUE_REQUEST_ME_MENU_TOOLBAR_CLICKED",onToolbarClicked);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",onAvatarDeselected);
         param1.removeEventListener("RWBIUE_HABBO_CLUB",onHabboClubEvent);
         param1.removeEventListener("RWUE_AVATAR_EDITOR_CLOSED",onHideAvatarEditor);
         param1.removeEventListener("RWUE_HIDE_AVATAR_EDITOR",onAvatarEditorClosed);
         param1.removeEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.removeEventListener("RWSUE_SETTINGS",onSettingsUpdate);
         param1.removeEventListener("HHTPNUFWE_AE_HIGHLIGHT",onTutorialEvent);
         param1.removeEventListener("HHTPNUFWE_AE_STARTED",onTutorialEvent);
         param1.removeEventListener("RWPUE_CREDIT_BALANCE",onCreditBalance);
         param1.removeEventListener("RWREUE_NORMAL_MODE",onNormalMode);
         param1.removeEventListener("RWREUE_NORMAL_MODE",onGameMode);
      }
      
      public function hide(param1:RoomWidgetRoomObjectUpdateEvent = null) : void
      {
         if(_SafeStr_6591 != null)
         {
            _SafeStr_6552.removeChild(_SafeStr_6591.window);
            _SafeStr_6591.dispose();
            _SafeStr_6591 = null;
         }
         _SafeStr_6552.visible = false;
         _SafeStr_7283 = false;
      }
      
      private function onUserInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         _SafeStr_2533 = param1.webID;
      }
      
      private function onSettingsUpdate(param1:RoomWidgetSettingsUpdateEvent) : void
      {
         if(!_SafeStr_7283)
         {
            return;
         }
         if(_SafeStr_6591.window.name == "me_menu_sound_settings")
         {
            (_SafeStr_6591 as MeMenuSoundSettingsView).updateSettings(param1);
         }
      }
      
      private function onTutorialEvent(param1:RoomWidgetTutorialEvent) : void
      {
         switch(param1.type)
         {
            case "HHTPNUFWE_AE_HIGHLIGHT":
               _SafeCls_48.log("* MeMenuWidget: onHighlightClothesIcon " + _SafeStr_7283 + " view: " + _SafeStr_6591.window.name);
               if(_SafeStr_7283 != true || _SafeStr_6591.window.name != "me_menu_top_view")
               {
                  return;
               }
               (_SafeStr_6591 as MeMenuMainView).setIconAssets("clothes_icon","me_menu_top_view","clothes_highlighter_blue");
               break;
            case "HHTPNUFWE_AE_STARTED":
               hide();
         }
      }
      
      private function onToolbarClicked(param1:RoomWidgetToolbarClickedUpdateEvent) : void
      {
         if(_SafeStr_7283)
         {
            if(_SafeStr_6552 != null && WindowToggle.isHiddenByOtherWindows(_SafeStr_6552))
            {
               _SafeStr_6552.activate();
               return;
            }
            _SafeStr_7283 = false;
         }
         else
         {
            _SafeStr_7283 = true;
         }
         if(_SafeStr_7283)
         {
            var _loc2_:RoomWidgetMeMenuMessage = new RoomWidgetMeMenuMessage("RWMMM_MESSAGE_ME_MENU_OPENED");
            if(messageListener != null)
            {
               messageListener.processWidgetMessage(null);
            }
            changeView("me_menu_top_view");
         }
         else
         {
            hide();
         }
      }
      
      private function onUpdateEffects(param1:RoomWidgetUpdateEffectsUpdateEvent) : void
      {
         _SafeStr_8884 = false;
         for each(var _loc2_ in param1.effects)
         {
            if(_loc2_.isInUse)
            {
               _SafeStr_8884 = true;
            }
         }
      }
      
      private function onAvatarDeselected(param1:Event) : void
      {
         if(_SafeStr_6591 != null && _SafeStr_6591.window.name != "me_menu_my_clothes_view")
         {
            hide();
         }
      }
      
      private function onAvatarEditorClosed(param1:RoomWidgetAvatarEditorUpdateEvent) : void
      {
         if(_SafeStr_6591 != null && _SafeStr_6591.window.name == "me_menu_my_clothes_view")
         {
            changeView("me_menu_top_view");
         }
      }
      
      private function onHideAvatarEditor(param1:RoomWidgetAvatarEditorUpdateEvent) : void
      {
         if(_SafeStr_6591 != null && _SafeStr_6591.window.name == "me_menu_my_clothes_view")
         {
            changeView("me_menu_top_view");
         }
      }
      
      private function onWaveEvent(param1:RoomWidgetWaveUpdateEvent) : void
      {
         _SafeCls_48.log("[MeMenuWidget] Wave Event received");
      }
      
      private function onMiniMailUpdate(param1:RoomWidgetMiniMailUpdateEvent) : void
      {
         if(_SafeStr_6591)
         {
            _SafeStr_6591.updateUnseenItemCount("minimail",handler.container.messenger.getUnseenMiniMailMessageCount());
         }
      }
      
      private function onDanceEvent(param1:RoomWidgetDanceUpdateEvent) : void
      {
         _SafeCls_48.log("[MeMenuWidget] Dance Event received, style: " + param1.style);
      }
      
      private function onHabboClubEvent(param1:RoomWidgetHabboClubUpdateEvent) : void
      {
         var _loc2_:* = param1.daysLeft != _SafeStr_8844;
         _SafeStr_8844 = param1.daysLeft;
         _SafeStr_10015 = param1.periodsLeft;
         _SafeStr_10154 = param1.pastPeriods;
         _SafeStr_9492 = param1.allowClubDances;
         _loc2_ ||= param1.clubLevel != _SafeStr_9377;
         _SafeStr_9377 = param1.clubLevel;
         if(_loc2_)
         {
            if(_SafeStr_6591 != null)
            {
               changeView(_SafeStr_6591.window.name);
            }
         }
      }
      
      private function onCreditBalance(param1:RoomWidgetPurseUpdateEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_9921 = param1.balance;
         localizations.registerParameter("widget.memenu.credits","credits",_SafeStr_9921.toString());
      }
      
      private function onNormalMode(param1:RoomWidgetRoomEngineUpdateEvent) : void
      {
         _SafeStr_8016 = false;
      }
      
      private function onGameMode(param1:RoomWidgetRoomEngineUpdateEvent) : void
      {
         _SafeStr_8016 = true;
      }
      
      public function get allowHabboClubDances() : Boolean
      {
         return _SafeStr_9492;
      }
      
      public function get isHabboClubActive() : Boolean
      {
         return _SafeStr_8844 > 0;
      }
      
      public function get habboClubDays() : int
      {
         return _SafeStr_8844;
      }
      
      public function get habboClubPeriods() : int
      {
         return _SafeStr_10015;
      }
      
      public function get habboClubLevel() : int
      {
         return _SafeStr_9377;
      }
      
      public function get isMinimailEnabled() : Boolean
      {
         return _SafeStr_9447;
      }
      
      public function get config() : _SafeCls_53
      {
         return _config;
      }
      
      public function get hasEffectOn() : Boolean
      {
         return _SafeStr_8884;
      }
      
      public function get isDancing() : Boolean
      {
         return _SafeStr_9560;
      }
      
      public function set isDancing(param1:Boolean) : void
      {
         _SafeStr_9560 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get unreadMiniMailMessageCount() : int
      {
         return handler.container.messenger.getUnseenMiniMailMessageCount();
      }
      
      override public function release() : void
      {
         hide();
         super.release();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6591 = "_-R1m"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_8016 = "_-3X"
 * @identifier _SafeStr_8844 = "_-Et"
 * @identifier _SafeStr_8884 = "_-CH"
 * @identifier _SafeStr_9377 = "_-J24"
 * @identifier _SafeStr_9447 = "_-J1S"
 * @identifier _SafeStr_9492 = "_-L1H"
 * @identifier _SafeStr_9560 = "_-v2"
 * @identifier _SafeStr_9921 = "_-xJ"
 * @identifier _SafeStr_10015 = "_-Dx"
 * @identifier _SafeStr_10154 = "_-D2c"
 * @identifier _SafeStr_10617 = "_-S1D"
 * @identifier _SafeStr_11004 = "_-l1M"
 */
