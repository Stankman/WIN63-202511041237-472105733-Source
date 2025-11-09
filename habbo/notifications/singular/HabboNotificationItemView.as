package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import com.sulake.habbo.window.widgets._SafeCls_6153;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class HabboNotificationItemView implements _SafeCls_75
   {
      
      public static const MAX_HEIGHT:int = 70;
      
      public static const SIDE_MARGIN:int = 5;
      
      private static const STATE_IDLE:int = 0;
      
      private static const STATE_FADE_IN:int = 1;
      
      private static const STATE_DISPLAY:int = 2;
      
      private static const STATE_FADE_OUT:int = 3;
      
      private static const STATE_SWIPE_OUT:int = 4;
      
      private var _SafeStr_2157:_SafeCls_52;
      
      private var _window:_SafeCls_5959;
      
      private var _SafeStr_2448:HabboNotificationItem;
      
      private var _hovering:Boolean = false;
      
      private var _styleConfig:_SafeCls_58;
      
      private var _viewConfig:_SafeCls_58;
      
      private var _SafeStr_8159:uint;
      
      private var _SafeStr_8116:uint;
      
      private var _SafeStr_8017:uint;
      
      private var _SafeStr_8342:uint;
      
      private var _margin:int;
      
      private var _SafeStr_7248:Number;
      
      private var _resizeMargin:int;
      
      private var _SafeStr_9314:int;
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_9448:int;
      
      public function HabboNotificationItemView(param1:_SafeCls_52, param2:IAsset, param3:_SafeCls_4295, param4:_SafeCls_58, param5:_SafeCls_58, param6:HabboNotificationItem)
      {
         super();
         _SafeStr_2157 = param1;
         _styleConfig = param4;
         _viewConfig = param5;
         var _loc7_:XmlAsset = param2 as XmlAsset;
         if(_loc7_ == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc7_.content as XML,1);
         _window.tags.push("notificationview");
         _window.context.getDesktopWindow().addEventListener("WE_RESIZED",onRoomViewResized);
         _window.procedure = onWindowEvent;
         _window.blend = 0;
         _window.visible = false;
         var _loc8_:ITextWindow = _SafeCls_5986(_window).findChildByTag("notification_text") as ITextWindow;
         if(_loc8_ != null)
         {
            _resizeMargin = _window.height - _loc8_.bottom;
         }
         else
         {
            _resizeMargin = 15;
         }
         _SafeStr_9314 = _window.height;
         _margin = 4;
         _SafeStr_7248 = 0;
         _SafeStr_2288 = 0;
         if(param6.style.styleName == "nft_opening")
         {
            showNftOpeningNotification(param6);
         }
         else if(param6.style.styleName == "treasure_hunt")
         {
            showTreasureHuntNotification(param6);
         }
         else
         {
            showNormalNotification(param6);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_2288 == 0;
      }
      
      public function get verticalPosition() : int
      {
         return _margin;
      }
      
      private function showTreasureHuntNotification(param1:HabboNotificationItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         _window.findChildByName("treasure_hunt_image").visible = param1.style.icon == null;
         showNormalNotification(param1);
      }
      
      private function showNftOpeningNotification(param1:HabboNotificationItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc6_:String = param1.content;
         setNotificationText(_loc6_);
         var _loc2_:IProductDisplayInfo = param1.style.extraData[0];
         var _loc7_:String = param1.style.extraData[1];
         var _loc5_:uint = uint(param1.style.extraData[2]);
         var _loc3_:_SafeCls_6153 = (_window.findChildByName("icon_widget") as _SafeCls_6062).widget as _SafeCls_6153;
         _loc3_.productInfo = _loc2_;
         var _loc4_:_SafeCls_5973 = _window.findChildByName("rarity_text") as _SafeCls_5973;
         _loc4_.caption = _SafeStr_2157.getLocalization("collectibles.item.rarity") + ": " + _loc7_;
         reposition();
         startFadeIn();
      }
      
      private function showNormalNotification(param1:HabboNotificationItem) : void
      {
         var _loc2_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:String = param1.content;
         setNotificationText(_loc3_);
         if(param1.style.iconAssetUri == null)
         {
            _loc2_ = param1.style.icon;
            setNotificationIcon(_loc2_);
         }
         else
         {
            IStaticBitmapWrapperWindow(_SafeCls_5986(_window).findChildByTag("notification_icon_static")).assetUri = param1.style.iconAssetUri;
         }
         _SafeStr_2448 = param1;
         reposition();
         startFadeIn();
      }
      
      public function replaceIcon(param1:BadgeImageReadyEvent) : void
      {
         if(param1.badgeId != _SafeStr_2448.style.iconSrc)
         {
            return;
         }
         if(param1.badgeImage != null)
         {
            setNotificationIcon(param1.badgeImage);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         switch(_SafeStr_2288)
         {
            case 1:
               _SafeStr_8159 += param1;
               _loc3_ = _SafeStr_8159 / Number(_viewConfig["time_fade_in"]);
               if(_SafeStr_8159 > int(_viewConfig["time_fade_in"]))
               {
                  startDisplay();
               }
               adjustBlend(_loc3_);
               break;
            case 2:
               _SafeStr_8342 += param1;
               if(_SafeStr_8342 > int(_viewConfig["time_display"]) && !_hovering)
               {
                  startFadeOut();
               }
               break;
            case 3:
               _SafeStr_8116 += param1;
               _loc4_ = 1 - _SafeStr_8116 / Number(_viewConfig["time_fade_out"]);
               adjustBlend(_loc4_);
               if(_SafeStr_8116 > int(_viewConfig["time_fade_out"]))
               {
                  startIdling();
               }
               break;
            case 4:
               _SafeStr_8017 += param1;
               _loc2_ = _SafeStr_8017 / Number(_viewConfig["time_swipe_out"]);
               adjustSwipeOut(_loc2_);
               if(_SafeStr_8017 > int(_viewConfig["time_swipe_out"]))
               {
                  startIdling();
               }
         }
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_2448 != null)
         {
            _SafeStr_2448.dispose();
            _SafeStr_2448 = null;
         }
      }
      
      private function setNotificationText(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeCls_5986(_window).findChildByTag("notification_text") as ITextWindow;
         if(_loc2_ == null || param1 == null)
         {
            return;
         }
         _window.height = 0;
         _loc2_.text = param1;
         _loc2_.height = _loc2_.textHeight + _resizeMargin;
         if(_window.height < _SafeStr_9314)
         {
            _window.height = _SafeStr_9314;
         }
      }
      
      private function setNotificationIcon(param1:BitmapData) : void
      {
         var _loc6_:BitmapData = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_6139 = _SafeCls_5986(_window).findChildByTag("notification_icon") as _SafeCls_6139;
         if(_loc4_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            _loc4_.bitmap = null;
            return;
         }
         if(param1.width < _loc4_.width && param1.height < _loc4_.height)
         {
            _loc6_ = new BitmapData(_loc4_.width,_loc4_.height,true,0);
            _loc2_ = (_loc4_.width - param1.width) / 2;
            _loc3_ = (_loc4_.height - param1.height) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(_loc2_,_loc3_));
         }
         else if(param1.width < param1.height)
         {
            _loc6_ = new BitmapData(param1.height,param1.height,true,0);
            _loc5_ = (param1.height - param1.width) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(_loc5_,0));
         }
         else if(param1.width > param1.height)
         {
            _loc6_ = new BitmapData(param1.width,param1.width,true,0);
            _loc5_ = (param1.width - param1.height) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(0,_loc5_));
         }
         else
         {
            _loc6_ = new BitmapData(param1.width,param1.height);
            _loc6_.copyPixels(param1,param1.rect,new Point(0,0));
         }
         _loc4_.bitmap = _loc6_;
      }
      
      private function startFadeIn() : void
      {
         _SafeStr_8159 = 0;
         _SafeStr_2288 = 1;
         _window.visible = true;
      }
      
      private function startFadeOut() : void
      {
         _SafeStr_8116 = 0;
         _SafeStr_2288 = 3;
      }
      
      private function startSwipeOut() : void
      {
         _SafeStr_8017 = 0;
         _SafeStr_2288 = 4;
      }
      
      private function startDisplay() : void
      {
         _SafeStr_8342 = 0;
         _SafeStr_2288 = 2;
      }
      
      private function startIdling() : void
      {
         _SafeStr_2288 = 0;
         _window.visible = false;
      }
      
      public function reposition(param1:int = -1) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6080 = _window.context.getDesktopWindow();
         if(_loc2_ == null)
         {
            return;
         }
         if(param1 != -1)
         {
            _margin = param1;
         }
         _window.x = _loc2_.width - _window.width - 5;
         _window.y = _margin;
         _SafeStr_9448 = _window.x;
      }
      
      public function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK" && param1.target.tags.indexOf("slide_notification_away") != -1)
         {
            startSwipeOut();
            return;
         }
         if(param1.type == "WME_OVER")
         {
            _hovering = true;
         }
         else if(param1.type == "WME_OUT")
         {
            _hovering = false;
         }
         else if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_2448 != null)
            {
               _SafeStr_2448.ExecuteUiLinks();
               startFadeOut();
            }
         }
      }
      
      private function onRoomViewResized(param1:_SafeCls_5966) : void
      {
         reposition();
      }
      
      private function adjustBlend(param1:Number) : void
      {
         _SafeStr_7248 = param1;
         if(_SafeStr_7248 > 1)
         {
            _SafeStr_7248 = 1;
         }
         if(_SafeStr_7248 < 0)
         {
            _SafeStr_7248 = 0;
         }
         _window.blend = _SafeStr_7248;
      }
      
      private function adjustSwipeOut(param1:Number) : void
      {
         _window.x = _SafeStr_9448 + param1 * _viewConfig["distance_swipe_out"];
      }
      
      public function get height() : int
      {
         return int(_viewConfig["height"]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6153 = "_-nY"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2448 = "_-zf"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_8017 = "_-K1g"
 * @identifier _SafeStr_8116 = "_-f1Z"
 * @identifier _SafeStr_8159 = "_-Au"
 * @identifier _SafeStr_8342 = "_-w1n"
 * @identifier _SafeStr_9314 = "_-J2O"
 * @identifier _SafeStr_9448 = "_-jw"
 */
