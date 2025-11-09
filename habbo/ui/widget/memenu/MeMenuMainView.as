package com.sulake.habbo.ui.widget.memenu
{
   import _SafePkg_368._SafeCls_1023;
   import _SafePkg_459._SafeCls_1225;
   import _SafePkg_1754._SafeCls_1753;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.widget.enums.AvatarExpressionEnum;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetAvatarEditorMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetAvatarExpressionMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDanceMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenCatalogMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenInventoryMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenProfileMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRequestWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetShowOwnRoomsMessage;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class MeMenuMainView implements IMeMenuView
   {
      
      public static const VIEW_ELEMENT_TYPE_MINI_MAIL:String = "minimail";
      
      private var _SafeStr_6541:MeMenuWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _icons:Dictionary;
      
      private var _perkAllowancesMessageEvent:_SafeCls_1023;
      
      private var _config:_SafeCls_53;
      
      public function MeMenuMainView(param1:_SafeCls_53)
      {
         super();
         _config = param1;
      }
      
      public function init(param1:MeMenuWidget, param2:String) : void
      {
         _icons = new Dictionary();
         _icons["rooms_icon"] = ["gohome_white","gohome_color"];
         _icons["dance_icon"] = ["dance_white","dance_color"];
         _icons["clothes_icon"] = ["clothes_white","clothes_color"];
         _icons["effects_icon"] = ["effects_white","effects_color"];
         _icons["badges_icon"] = ["badges_white","badges_color"];
         _icons["wave_icon"] = ["wave_white","wave_color"];
         _icons["hc_icon"] = ["_white","_color"];
         _icons["settings_icon"] = ["settings_white","settings_color"];
         _icons["credits_icon"] = ["credits_white","credits_color"];
         _icons["minimail_icon"] = ["minimail_white","minimail_color"];
         _icons["profile_icon"] = ["profile_white","profile_color"];
         _icons["achievements_icon"] = ["achievements_white","achievements_color"];
         _icons["talents_icon"] = ["compass_white","compass_color"];
         _icons["guide_icon"] = ["lighthouse_white","lighthouse_color"];
         _SafeStr_6541 = param1;
         _perkAllowancesMessageEvent = new _SafeCls_1023(onPerkAllowances);
         _SafeStr_6541.handler.container.connection.addMessageEvent(_perkAllowancesMessageEvent);
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         if(_perkAllowancesMessageEvent)
         {
            _SafeStr_6541.handler.container.connection.removeMessageEvent(_perkAllowancesMessageEvent);
            _perkAllowancesMessageEvent = null;
         }
         _SafeStr_6541 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function setIconAssets(param1:String, param2:String, param3:String = null, param4:String = null) : void
      {
         if(_icons[param1] == null)
         {
            return;
         }
         if(param3 != null)
         {
            _icons[param1][0] = param3;
         }
         if(param4 != null)
         {
            _icons[param1][1] = param4;
         }
         setElementImage(param1,param3);
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc3_:Number = NaN;
         if(_SafeStr_6541 == null)
         {
            return;
         }
         var _loc5_:String = "memenu_main";
         var _loc6_:Boolean = false;
         if(_SafeStr_6541.config.getBoolean("simple.memenu.enabled"))
         {
            _loc5_ += "_simple";
            _loc6_ = true;
         }
         var _loc4_:XmlAsset = _SafeStr_6541.assets.getAssetByName(_loc5_) as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            throw new Error("Failed to construct me menu main window from XML!");
         }
         _window.name = param1;
         if(!_SafeStr_6541.config.getBoolean("talent.track.enabled") && _loc6_)
         {
            _window.findChildByName("guide").rectangle = _window.findChildByName("talents").rectangle;
            _window.findChildByName("talents").visible = false;
         }
         if(_SafeStr_6541.config.getBoolean("guides.enabled"))
         {
            setGuideToolVisibility(_SafeStr_6541.handler.container.sessionDataManager.isPerkAllowed("USE_GUIDE_TOOL"));
         }
         for(var _loc11_ in _icons)
         {
            var _loc12_:Array = _icons[_loc11_];
            if(!(_loc12_ == null || null.length == 0))
            {
               var _loc7_:String = null[0];
               _loc3_ = 1;
               switch(_loc11_)
               {
                  case "dance_icon":
                  case "wave_icon":
                     if(_SafeStr_6541.hasEffectOn)
                     {
                        _loc3_ = 0.5;
                     }
                     break;
                  case "effects_icon":
                     if(_SafeStr_6541.isDancing)
                     {
                        _loc3_ = 0.5;
                     }
                     break;
                  case "hc_icon":
                     _loc7_ = getClubAssetNameBase() + null;
                     if(!_SafeStr_6541.isHabboClubActive)
                     {
                        setElementText("hc_text",_SafeStr_6541.localizations.getLocalization("widget.memenu.hc.join"));
                        break;
                     }
                     if(_SafeStr_6541.habboClubLevel == 2)
                     {
                        var _loc9_:String = "widget.memenu.vip";
                     }
                     else
                     {
                        _loc9_ = "widget.memenu.hc";
                     }
                     if(_SafeStr_6541.habboClubPeriods > 0)
                     {
                        _loc9_ = null + ".long";
                     }
                     _SafeStr_6541.localizations.registerParameter(null,"days",String(_SafeStr_6541.habboClubDays));
                     _SafeStr_6541.localizations.registerParameter(null,"months",String(_SafeStr_6541.habboClubPeriods));
                     setElementText("hc_text",_SafeStr_6541.localizations.getLocalization(null));
                     break;
                  case "minimail_icon":
                     if(!_SafeStr_6541.isMinimailEnabled)
                     {
                        _loc3_ = 0.5;
                        break;
                     }
                     var _loc8_:int = _SafeStr_6541.unreadMiniMailMessageCount;
                     if(_loc8_ == -1 || 0 > 0)
                     {
                        updateUnseenCounter("minimail",0);
                     }
               }
               setElementImage(_loc11_,null,_loc3_);
            }
         }
         var _loc10_:int = 0;
         while(0 < _window.numChildren)
         {
            var _loc2_:_SafeCls_5959 = _window.getChildAt(0);
            null.addEventListener("WME_CLICK",onButtonClicked);
            null.addEventListener("WME_OVER",onMouseOverOrOut);
            null.addEventListener("WME_OUT",onMouseOverOrOut);
            _loc10_++;
         }
      }
      
      private function updateUnseenCounter(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_5986 = _window.findChildByName(param1) as _SafeCls_5986;
         var _loc4_:_SafeCls_5986 = _loc3_.findChildByName("unseen_counter") as _SafeCls_5986;
         if(param2 == 0)
         {
            if(_loc4_)
            {
               _loc3_.removeChild(_loc4_);
               _loc3_.invalidate();
            }
            return;
         }
         if(!_loc4_)
         {
            _loc4_ = _SafeStr_6541.windowManager.createUnseenItemCounter();
            _loc4_.name = "unseen_counter";
            _loc3_.addChild(_loc4_);
         }
         (_loc4_.findChildByName("count") as ITextWindow).text = param2 > 0 ? param2.toString() : " ";
         _loc4_.x = _loc3_.width - _loc4_.width - 5;
         _loc4_.y = 5;
      }
      
      private function getClubAssetNameBase() : String
      {
         switch(_SafeStr_6541.habboClubLevel)
         {
            case 0:
            case 1:
               return "club";
            case 2:
               return "vip";
            default:
               return null;
         }
      }
      
      private function setElementImage(param1:String, param2:String, param3:Number = 1) : void
      {
         var _loc8_:_SafeCls_6139 = _window.findChildByName(param1) as _SafeCls_6139;
         var _loc7_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param2) as BitmapDataAsset;
         if(_loc8_ == null)
         {
            _SafeCls_48.log("Could not find element: " + param1);
            return;
         }
         if(_loc7_ == null || _loc7_.content == null)
         {
            _SafeCls_48.log("Could not find asset: " + param2);
            return;
         }
         var _loc5_:BitmapData = _loc7_.content as BitmapData;
         _loc8_.bitmap = new BitmapData(_loc8_.width,_loc8_.height,true,0);
         var _loc4_:int = (_loc8_.width - _loc5_.width) / 2;
         var _loc6_:int = (_loc8_.height - _loc5_.height) / 2;
         _loc8_.bitmap.copyPixels(_loc5_,_loc5_.rect,new Point(_loc4_,_loc6_));
         _loc8_.blend = param3;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         var _loc3_:ITextWindow = _window.findChildByName(param1) as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.text = param2;
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "dance":
               if(_SafeStr_6541.hasEffectOn)
               {
                  return;
               }
               _SafeStr_6541.changeView("me_menu_dance_moves_view");
               break;
            case "wave":
            case "blow":
               if(_SafeStr_6541.hasEffectOn)
               {
                  return;
               }
               if(_SafeStr_6541.isDancing)
               {
                  _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetDanceMessage(0));
                  _SafeStr_6541.isDancing = false;
               }
               var _loc4_:AvatarExpressionEnum = AvatarExpressionEnum.WAVE;
               if(_loc3_ == "blow")
               {
                  _loc4_ = AvatarExpressionEnum.BLOW;
               }
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetAvatarExpressionMessage(null));
               _SafeStr_6541.hide();
               break;
            case "effects":
               if(_SafeStr_6541.isDancing)
               {
                  return;
               }
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetRequestWidgetMessage("RWRWM_EFFECTS"));
               _SafeStr_6541.hide();
               break;
            case "rooms":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetShowOwnRoomsMessage());
               _SafeStr_6541.hide();
               break;
            case "badges":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetOpenInventoryMessage("inventory_badges"));
               _SafeStr_6541.hide();
               break;
            case "clothes":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetAvatarEditorMessage("RWCM_OPEN_AVATAR_EDITOR"));
               _SafeStr_6541.hide();
               break;
            case "hc":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetOpenCatalogMessage("RWOCM_CLUB_MAIN"));
               _SafeStr_6541.hide();
               break;
            case "settings":
               _SafeStr_6541.changeView("me_menu_settings_view");
               break;
            case "minimail":
               if(_SafeStr_6541.isMinimailEnabled)
               {
                  HabboWebTools.openMinimail("#mail/inbox/");
                  _SafeStr_6541.hide();
               }
               break;
            case "credits":
               HabboWebTools.openWebPageAndMinimizeClient(_config.getProperty("web.shop.relativeUrl"));
               _SafeStr_6541.hide();
               break;
            case "profile":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetOpenProfileMessage("RWOPEM_OPEN_USER_PROFILE",_SafeStr_6541.userId,"me_menu"));
               _SafeStr_6541.hide();
               break;
            case "achievements":
               _SafeStr_6541.handler.container.questEngine.showAchievements();
               _SafeStr_6541.hide();
               break;
            case "guide":
               _SafeStr_6541.handler.container.toolbar.toggleWindowVisibility("GUIDE");
               _SafeStr_6541.hide();
               break;
            case "talents":
               var _loc5_:String = _SafeStr_6541.handler.container.sessionDataManager.currentTalentTrack;
               _SafeStr_6541.handler.container.habboTracking.trackTalentTrackOpen(null,"memenu");
               _SafeStr_6541.handler.container.connection.send(new _SafeCls_1225(null));
               break;
            default:
               _SafeCls_48.log("Me Menu Main View: unknown button: " + _loc3_);
         }
         HabboTracking.getInstance().trackEventLog("MeMenu","click",_loc3_);
      }
      
      private function onAlertClicked(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      private function onMouseOverOrOut(param1:WindowMouseEvent) : void
      {
         var _loc8_:Array = null;
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc4_:String = _loc2_.name;
         var _loc7_:String = _loc4_ + "_icon";
         var _loc3_:int = param1.type == "WME_OVER" ? 1 : 0;
         switch(_loc4_)
         {
            case "dance":
               if(_SafeStr_6541.hasEffectOn)
               {
                  return;
               }
               break;
            case "minimail":
               if(!_SafeStr_6541.isMinimailEnabled)
               {
                  return;
               }
               break;
            case "wave":
               if(_SafeStr_6541.hasEffectOn)
               {
                  return;
               }
               break;
            case "effects":
               if(_SafeStr_6541.isDancing)
               {
                  return;
               }
               break;
            case "hc":
               var _loc6_:String = getClubAssetNameBase();
         }
         _loc7_ = _loc4_ + "_icon";
         _loc8_ = _icons[_loc7_];
         if(_loc8_ != null)
         {
            var _loc5_:String = "" + _loc8_[_loc3_];
            setElementImage(_loc7_,null);
         }
      }
      
      private function onPerkAllowances(param1:_SafeCls_1023) : void
      {
         var _loc2_:_SafeCls_1753 = param1.getParser();
         setGuideToolVisibility(_loc2_.isPerkAllowed("USE_GUIDE_TOOL"));
      }
      
      private function setGuideToolVisibility(param1:Boolean) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5959 = null;
         if(_window && _SafeStr_6541)
         {
            _loc3_ = _window.findChildByName("guide");
            _loc2_ = _window.findChildByName("achievements");
            if(_loc3_)
            {
               _loc3_.visible = param1;
               _window.height = param1 ? _loc3_.bottom : _loc2_.bottom;
               _SafeStr_6541.updateSize();
            }
         }
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:* = param1;
         if("minimail" === _loc4_)
         {
            _loc3_ = _SafeStr_6541.unreadMiniMailMessageCount;
            updateUnseenCounter("minimail",_loc3_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_1023 = "_-4h"
 * @identifier _SafeCls_1225 = "_-y13"
 * @identifier _SafeCls_1753 = "_-U1F"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_368 = "_-6r"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafePkg_1754 = "_-xd"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
